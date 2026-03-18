---
name: audit-check
description: Review audit ledgers and board items for outstanding findings. Use to check open issues or clean up resolved ones.
argument-hint: "[check|cleanup] [domain]"
user-invocable: true
allowed-tools: "Read, Glob, Grep, Bash, Edit, Write"
---

# Audit Check Skill

Verify audit findings, board items, and completion status.

## Live context

**Active board items:**
!`.claude/scripts/board-active.sh`

**Available audit files:**
!`ls docs/team/audits/*.md 2>/dev/null || echo "No audit files found"`

## What to do

Parse `$ARGUMENTS` for mode and optional domain filter:
- First word: `check` (default) or `cleanup`
- Second word: optional domain name to filter by (e.g. `security`, `architecture`, `qa`)

---

### Mode: `check` (default)

1. The board is already loaded above
2. Read the relevant audit ledgers in `docs/team/audits/`
3. For each open finding:
   - Check if related commits exist: `git log --oneline --grep="<finding-id>"`
   - Check if the item appears in `docs/team/BOARD.md` as still active or completed
4. Report:
   - Total open findings per domain (with severity breakdown)
   - Findings that have commits but aren't checked off
   - Findings checked off but missing commits

**Output format:**
```
Audit Check: [domain or all]
━━━━━━━━━━━━━━━━━━━━━━
Open:  X items (Y critical, Z high)
Done:  X items
──────────────────────
[List of open items with status]
```

---

### Mode: `cleanup`

Cross-reference audit ledgers against commits and the board archive. Move resolved findings to the archive.

1. Read each audit ledger in `docs/team/audits/`
2. For each open finding, search commits: `git log --oneline --all --grep="<id>"`
3. Present resolved vs open to the user for confirmation
4. After confirmation:
   - Remove resolved findings from the ledger's open section
   - Append them to `docs/team/reports/archive.md` with commit reference
5. Commit the changes

**Rules:**
- Audit ledgers contain ONLY open findings
- Resolved items go to `docs/team/reports/archive.md`
- Always confirm with user before modifying ledger files
