---
name: ship
description: Commit, push, and open a PR for the current branch.
argument-hint: "[commit message]"
user-invocable: true
allowed-tools: "Bash, Read, Grep, Glob"
---

# Ship Skill

Commit and open a PR. No auto-merge, no auto-pull, no cleanup.

## Prerequisites

- Must NOT be on main/master. If on main, abort: "Switch to a feature branch first."

## Live context

**Current branch:**
!`git branch --show-current`

**Working tree status:**
!`git status --short`

## Flow

### 1. Commit

- Stage changes: use specific files or `git add -A` if the working tree is clean
- Commit with `$ARGUMENTS` as the message, or auto-generate from `git diff --stat`
- Append `Co-Authored-By: Claude Sonnet 4.6 <noreply@anthropic.com>`

### 2. Push + PR

```bash
git push -u origin <branch>
gh pr create --base main --title "<message>" --body "$(cat <<'EOF'
## Summary
<2-3 bullets from diff>

🤖 Generated with [Claude Code](https://claude.com/claude-code)
EOF
)"
```

### 3. Report

Print the PR URL. Done. User merges from GitHub when ready.

## Rules

- Never commit on main/master — always a branch
- Never auto-merge — user decides when to merge
- Never run `git pull`, `git reset`, or worktree cleanup — user's repo, user's call
- If `gh` is not installed, push and give the user the branch name to open a PR manually
