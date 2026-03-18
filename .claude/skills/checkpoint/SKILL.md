---
name: checkpoint
description: Create, verify, or list workflow checkpoints to track progress and enable safe rollbacks during a session.
user-invocable: true
argument-hint: "[create|verify|list|clear] [name]"
allowed-tools: "Bash, Read, Write"
---

# Checkpoint

Create named checkpoints during a work session to track progress, compare states, and enable safe rollback.

## Usage

```
/checkpoint create feature-start    — snapshot current state
/checkpoint verify feature-start    — compare current state to checkpoint
/checkpoint list                    — show all checkpoints
/checkpoint clear                   — remove old checkpoints (keeps last 5)
```

## Create Checkpoint

1. Run a quick sanity check on current state (tests passing, build clean)
2. Create a git commit or stash tagged with the checkpoint name
3. Log to `.claude/checkpoints.log`:
   ```bash
   echo "$(date +%Y-%m-%d-%H:%M) | $CHECKPOINT_NAME | $(git rev-parse --short HEAD)" >> .claude/checkpoints.log
   ```
4. Report: `Checkpoint created: [name] @ [sha]`

## Verify Checkpoint

1. Read the checkpoint from `.claude/checkpoints.log`
2. Compare current state to checkpoint:
   - Files added/modified since checkpoint
   - Test pass rate now vs then
   - Build status now vs then

3. Report:
   ```
   CHECKPOINT COMPARISON: [name]
   ════════════════════════════
   Files changed: X
   Tests:  +Y passed / -Z failed
   Build:  [PASS/FAIL]
   ```

## List Checkpoints

Show all checkpoints with name, timestamp, git SHA, and status (current / behind / ahead).

## Typical Workflow

```
[Start feature]   → /checkpoint create feature-start
[Core done]       → /checkpoint create core-done
[Verify progress] → /checkpoint verify feature-start
[Refactor]        → /checkpoint create refactor-done
[Before PR]       → /checkpoint verify feature-start
```

## Rules

- Checkpoints are lightweight — use them often, especially before risky changes
- `create` before any major refactor, not after
- `verify` before submitting a PR to confirm net progress
