---
name: dev-agent
description: Launch a developer agent in an isolated worktree to implement any task — board item, feature, bug fix, or refactor.
argument-hint: "[task description or board item keyword]"
user-invocable: true
allowed-tools: "Read, Glob, Grep, Bash, Task, TaskOutput, TaskCreate, TaskUpdate, TaskList"
---

# Dev Agent Skill

Launch a developer agent in an isolated worktree to implement a task autonomously.

## What to do

### Step 1: Identify the task

1. If `$ARGUMENTS` matches a board item keyword, use that board item as the task
2. If `$ARGUMENTS` is a free-form description, use it directly
3. If `$ARGUMENTS` is empty, ask the user what they want built

### Step 2: Classify the task domain

Determine which area(s) the task touches:

- **Backend only** — new API endpoint, service, data model
- **Frontend only** — new page, component, hook, styling
- **Full-stack** — both backend + frontend changes
- **Refactor** — restructuring existing code
- **Bug fix** — fixing broken behavior
- **Tests** — adding or fixing tests

### Step 3: Gather context for the agent

Read the relevant reference files based on the domain. The agent needs concrete examples, not abstract descriptions.

**For backend tasks**, read:
- The most similar existing module/service
- Any service the task depends on

**For frontend tasks**, read:
- The most similar existing page/component
- Any API endpoints the frontend will call

**For full-stack**, read both sets above.

### Step 4: Build the agent prompt

Construct a detailed prompt with these sections:

```
## Task
[Clear description of what to build]

## Architecture Context
[Paste the relevant conventions from CLAUDE.md — compact rules, patterns, do-nots]

## Reference Code
[Paste the actual code from similar existing files — agents work better with examples than descriptions]

## File Boundaries
[Explicit list of files the agent may create or modify — nothing else]

## Acceptance Criteria
- [What the agent must deliver]
- Must write tests
- Must run the test suite and pass

## Before finishing
You MUST commit all changes before your task ends.
If you do not commit, the worktree will be cleaned up and ALL your work will be lost.
git add [your files] && git commit -m "[short description]"
```

### Step 5: Choose model

- **Haiku** — simple file moves, renames, config changes
- **Sonnet** — standard features, bug fixes, tests, single-module work (default)
- **Opus** — multi-module refactors, architecture decisions, complex debugging

### Step 6: Launch

1. Create a TaskCreate entry for tracking
2. Launch the agent:
   ```
   Task tool:
     subagent_type: "general-purpose"
     isolation: "worktree"
     run_in_background: true
     model: [chosen model]
     prompt: [built prompt]
   ```
3. Tell the user what was launched and what to expect

### Step 7: On completion

When notified the agent finished:

1. Summarize: files created/modified, test results, branch name
2. Update TaskList entry to completed
3. Tell the user how to review: `git diff main` from the worktree branch

## Rules

- Always use `isolation: "worktree"` — never let agents write to the main tree
- Always include reference code in the prompt, not just descriptions
- Always require the agent to run tests
- Default to `model: "sonnet"` unless the task clearly needs opus-level reasoning
- File boundaries must be explicit — agents should not wander
- If the task is ambiguous, ask the user to clarify before launching
- Never launch an agent for trivial tasks (< 3 lines of change) — just do it directly
- **Always include the commit instruction** — worktree cleanup removes uncommitted changes
