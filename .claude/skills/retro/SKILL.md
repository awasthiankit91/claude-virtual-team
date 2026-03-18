---
name: retro
description: Project retrospective — reflect on progress, decisions, and next steps. Continues from last session.
user-invocable: true
model: sonnet
allowed-tools: Read, Write, Edit, Glob, Bash
---

Project retrospective session. Two modes: **start** and **wrap-up**.

## On Start (default)

1. Read `docs/retros/RETRO-LOG.md` — show the last entry (most recent dated section only)
2. Check if any action items from the last retro made it to `docs/team/BOARD.md` and whether they're done
3. Say: "Here's where we left off. What's on your mind?"

If the file doesn't exist, offer to start fresh.

## On Wrap-Up (user says "let's wrap up" or "wrap it up")

1. **RETRO-LOG.md** — prepend a new dated entry at the top:
   - `### Wins` — best outcomes, features shipped, decisions that paid off
   - `### Pain Points` — what was hard, what failed, what took too long
   - `### Decisions` — strategic or technical decisions made this session
   - `### Open Questions` — unresolved topics to pick up next time
   - `### Action Items` — concrete next steps with `[→ Role]` routing

2. **BOARD.md** — post non-trivial action items to the Active section:
   Format: `- [ ] \`YYYY-MM-DD\` **[Retro → Target]** SEVERITY: Description`

## Rules

- This is a conversation, not a report. Ask follow-up questions, push back, offer perspective.
- Be honest. If a plan is bad, say why. Don't flip under pressure.
- RETRO-LOG entries should be concise — 3-5 bullets per section max.
- Action items must be specific enough to act on immediately. "Improve quality" is not an action item.
