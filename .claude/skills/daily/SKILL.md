---
name: daily
description: End-of-day ship log — what shipped, what broke, what's next. Factual record saved to docs/retros/daily/.
user-invocable: true
allowed-tools: "Bash, Read, Edit, Write, Glob, Grep"
---

# Daily Ship Log

Generate a factual end-of-day summary and save it.

## Live context

**Today's commits:**
!`git log --oneline --since="midnight" --format="%h %s"`

**Incidents today:**
!`ls docs/team/reports/incidents/*$(date +%Y-%m-%d)* 2>/dev/null || echo "none"`

## What to do

1. Pull today's commits via `git log --since="midnight"`
2. Check `docs/team/reports/incidents/` for today's incidents
3. Check the board for items completed today
4. Write to `docs/retros/daily/YYYY-MM-DD.md` (create dir if needed):

```markdown
# YYYY-MM-DD

> [One vivid line that captures the day — not "fixed bugs"]

## Shipped

- [commit-based, grouped by feature/area]

## Broke

- [incidents, regressions, or "Clean day."]

## Safeguards

- [new rules, hooks, or process changes added — omit section if none]

## Tomorrow

- [top 2-3 board items or open threads]
```

5. Keep it short. No filler. Every line earns its spot.

## Rules

- Pull from git log and board — don't rely on memory
- One-liner must be vivid and specific. "Fixed bugs" is banned.
- If nothing shipped, say so honestly: "Quiet day."
- Create `docs/retros/daily/` dir if it doesn't exist
