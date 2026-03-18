---
name: save-session
description: Capture current session state to a dated file so the next session can resume with full context — what worked, what failed, what's next.
user-invocable: true
allowed-tools: "Bash, Read, Write, Glob, Grep"
---

# Save Session

Capture everything that happened in this session and write it to a dated file so the next session picks up exactly where this one left off.

## When to Use

- End of a work session
- Before hitting context limits (run this first, then start a fresh session)
- After solving a complex problem worth remembering
- Before handing off to another person or session

## Process

### Step 1: Gather context

- Check `git diff` and `git log --oneline -10` for what changed
- Review what was discussed, attempted, and decided
- Note errors encountered and how they were resolved (or not)

### Step 2: Write the session file

Create `~/.claude/sessions/YYYY-MM-DD-<short-id>-session.tmp`

Short-id rules: lowercase a-z, digits 0-9, hyphens; minimum 8 chars; no uppercase/underscores.

Valid: `abc123de`, `frontend-worktree-1` — Invalid: `ABC123`, `short`, `test_id`

```bash
mkdir -p ~/.claude/sessions
```

### Step 3: File format

```markdown
# Session: YYYY-MM-DD

**Started:** [approximate time]
**Last Updated:** [current time]
**Project:** [project name or path]
**Topic:** [one-line summary]

---

## What We Are Building

[1-3 paragraphs: what it does, why it's needed, how it fits the larger system]

---

## What WORKED (with evidence)

- **[thing that works]** — confirmed by: [specific evidence: test passed, ran in browser, etc.]

If nothing confirmed: "Nothing confirmed working yet."

---

## What Did NOT Work (and why)

[Most important section. Exact reason so the next session doesn't retry the same thing.]

- **[approach tried]** — failed because: [exact reason / error message]

If nothing failed: "No failed approaches yet."

---

## What Has NOT Been Tried Yet

- [approach / idea worth trying]

---

## Current State of Files

| File | Status | Notes |
|------|--------|-------|
| `path/to/file` | ✅ Complete | [what it does] |
| `path/to/file` | 🔄 In Progress | [what's done, what's left] |
| `path/to/file` | ❌ Broken | [what's wrong] |
| `path/to/file` | 🗒️ Not Started | [planned but not touched] |

---

## Decisions Made

- **[decision]** — reason: [why this was chosen over alternatives]

---

## Blockers & Open Questions

- [blocker / open question]

---

## Exact Next Step

[Single most important thing to do when resuming. Specific enough to start without thinking.]

---

## Environment & Setup Notes

[Only if relevant — commands needed, env vars required, services to start. Omit if standard.]
```

### Step 4: Show and confirm

After writing, display the full contents and ask:

```
Session saved to [actual path]

Does this look accurate? Anything to correct or add?
```

Wait for confirmation before closing.

## Notes

- Each session gets its own file — never append to a previous session's file
- "What Did NOT Work" is the most critical section — future sessions will blindly retry failures without it
- Use `/resume-session` at the start of the next session to load this file
