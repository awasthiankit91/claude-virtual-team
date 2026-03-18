---
name: parallel-dispatch
description: Analyze board items for parallelizable work, launch multiple dev agents in isolated worktrees simultaneously, and track progress.
argument-hint: "[board-items-keyword|status]"
user-invocable: true
allowed-tools: "Read, Glob, Grep, Bash, Task, TaskOutput, TaskCreate, TaskUpdate, TaskList"
---

# Parallel Dispatch Skill

Analyze board items for parallel execution, launch dev agents in isolated worktrees, and track their progress.

## What to do

### `$ARGUMENTS` = `status`

1. Check for running background tasks using TaskList
2. For any running worktree agents, check their output for progress
3. Report status of each agent: running, completed, or failed

### `$ARGUMENTS` = anything else (or empty)

This is the main dispatch flow. Follow these steps precisely.

#### Step 1: Identify parallelizable items

1. Read `docs/team/BOARD.md` — scan for items assigned to `[* → Developer]`
2. If `$ARGUMENTS` is provided, filter to items matching that keyword
3. Analyze dependencies between items:
   - Items that share no file domains can run in parallel
   - Items where one depends on another's output must be sequential
4. Present the dependency analysis to the user

#### Step 2: Prepare agent contexts

For each parallel track, build a detailed prompt that includes:

1. **Task description** from the board item
2. **Architecture context** — key conventions from `CLAUDE.md` (paste the compact rules)
3. **Reference files** — read and include relevant existing code patterns (paste actual code, not descriptions)
4. **File boundaries** — explicit list of files the agent may create/modify
5. **Test requirement** — agent must write tests and run the test suite

#### Step 2.5: Verify boundary separation

**This step is mandatory before launching any agents.**

1. Collect the full file list for each agent into a boundary matrix
2. Check every file against every other agent's list — if any file appears in more than one agent, **stop and reassign** it to exactly one agent
3. Print the boundary matrix for user confirmation:

```
Agent 1 (Frontend):  src/components/Foo.tsx, src/pages/bar.tsx, ...
Agent 2 (Backend):   src/api/routes/baz.ts, src/services/qux.ts, ...

Conflicts: NONE ✓   (or list conflicts and proposed resolution)
```

4. **Do not proceed to Step 3 until the user confirms the boundary matrix.**

#### Step 3: Create dispatch files

For each agent, create `docs/team/dispatch/dev-[a/b/c].md` with:
- Assigned tasks and their board references
- File boundaries (explicit list)
- Status: `pending`

#### Step 4: Launch agents

1. Create TaskCreate entries for tracking
2. Launch each agent using the Task tool with:
   - `subagent_type: "general-purpose"`
   - `isolation: "worktree"`
   - `run_in_background: true`
   - Detailed prompt from Step 2
3. Report launched agents and their task IDs

#### Step 5: Monitor

1. Tell the user agents are running in background
2. When notified of completion, summarize results:
   - Files created/modified per agent
   - Test results
   - Worktree branch names for review
3. Update TaskList entries to completed

## Rules

- Always use `isolation: "worktree"` — agents must not conflict on the filesystem
- Always include reference code in agent prompts — agents work better with examples
- Always tell agents to run tests before finishing
- **Never launch more than 3 agents in parallel** (API rate limits)
- File boundaries must be non-overlapping — this is non-negotiable
- Never skip the boundary matrix confirmation (Step 2.5)
- Always include the commit instruction in every agent prompt — uncommitted work is lost when worktrees are cleaned up
