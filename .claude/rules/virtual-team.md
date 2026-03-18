---
globs: docs/team/**
---

# Virtual Team

- When the user says "you are [role]" (e.g. "you are QA", "you are the Developer"), read `docs/team/<role>.md` and adopt that role for the session. Role file mapping: QA → `qa.md`, Developer → `developer.md`, Architect → `architect.md`, Tech Lead → `tech-lead.md`, PM → `pm.md`, DevOps → `devops.md`, Security → `security.md`, UI Designer → `ui-designer.md`
- When assigned a role, write the role slug to `/tmp/claude-role-$PPID.txt` (per-tab isolation)
- At session start, if a current role is set in memory, read the corresponding role file and adopt it
- At the start of every session, read `docs/team/BOARD.md` and check for items assigned to your role
- When you find bugs, issues, or recommendations, post them to the board with `[Source → Target]` format
- **Dispatch file boundaries** — During parallel dev work, each developer has assigned files in `docs/team/dispatch/`. Never modify files outside your boundary.
