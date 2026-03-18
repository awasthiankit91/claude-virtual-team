---
name: board-update
description: Update BOARD.md — check off completed work, add new findings, or review active items.
argument-hint: "[check|add|review]"
user-invocable: true
allowed-tools: "Read, Edit, Grep, Bash"
---

# Board Update Skill

Manage `docs/team/BOARD.md` — the central team communication hub.

## Live context

**Current board (Active section):**
!`.claude/scripts/board-active.sh`

**Recent commits:**
!`git log --oneline -5`

## What to do

### `$ARGUMENTS` = `check` (default)

1. The board is already loaded above
2. Ask which item(s) to check off
3. For each completed item: remove it from Active, append to `docs/team/reports/archive.md` under today's date section with `- [x]`, a resolution note, and the commit hash
4. Do NOT leave items in a Done section — archive directly

### `$ARGUMENTS` = `add`

1. Ask for: severity (CRITICAL/HIGH/MEDIUM/LOW), source role, target role, description
2. Add new item to the Active section, sorted by severity (CRITICAL first, LOW last)
3. Format: `- [ ] \`YYYY-MM-DD\` **[Source → Target]** SEVERITY: Description`

### `$ARGUMENTS` = `review`

1. Summarize all Active items grouped by target role
2. Highlight items that are overdue or blocking other work
3. Flag any Inbox items that haven't been triaged

## Rules

- **Active section sorting**: CRITICAL → HIGH → MEDIUM → LOW
- Use `[Source → Target]` format for all items
- Items without a clear target go in Inbox for the Tech Lead to triage
- Completed items go to `docs/team/reports/archive.md` — never linger in Done
- Always include today's date on new items
