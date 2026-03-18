---
name: session-start
description: Bootstrap this session — load role, check board, summarize active work.
user-invocable: true
model: haiku
allowed-tools: Read, Glob, Bash
---

Bootstrap this session:

1. Read the current session role from memory (or ask the user which role to adopt if not set)
2. Read the corresponding `docs/team/<role>.md` file and adopt that role
3. Read `docs/team/BOARD.md` — list items assigned to my role (active only, grouped by priority)
4. Check `docs/team/dispatch/` for any active assignments with status != done
5. Give a 3-line summary: role, top priority item, any blockers
