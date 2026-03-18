# Dispatch: Dev A

**Sprint / Initiative:** [Name of the feature or sprint]
**Dispatched by:** Tech Lead
**Date:** YYYY-MM-DD
**Status:** pending | in-progress | done

---

## Assigned Tasks

| # | Board Item | Description | Priority |
|---|---|---|---|
| 1 | [QA → Developer] | [Task description] | HIGH |
| 2 | [Architect → Developer] | [Task description] | MEDIUM |

---

## File Boundaries

Dev A may ONLY create or modify the following files. Do not touch any file outside this list.

```
src/api/routes/[feature].ts         ← create
src/services/[feature].service.ts   ← create
src/services/[feature].service.spec.ts ← create
```

**Do NOT touch:**
- Any file assigned to Dev B or Dev C (see their dispatch files)
- `src/config/` — architecture concern, requires Architect approval
- Any auth/middleware files

---

## Architecture Context

[Paste the relevant compact rules from CLAUDE.md here]

Key patterns:
- [Stack-specific pattern 1]
- [Stack-specific pattern 2]

---

## Reference Code

[Paste actual code from the most similar existing file here]

---

## Completion Report

| Task | Status | Commit | Notes |
|---|---|---|---|
| [Task 1] | pending | — | — |
| [Task 2] | pending | — | — |

**Test results:** [paste test output here]

---

## Rules

- Run the full test suite before finishing
- Only commit your assigned files: `git add [specific files] && git commit -m "..."`
- Do NOT commit unrelated working tree changes
- If you discover a bug outside your scope, post it to `docs/team/BOARD.md` as `[Developer → QA]` — do not fix it yourself
