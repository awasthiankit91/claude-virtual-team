---
name: resume-session
description: Load the most recent session file and brief the new session on what was built, what failed, and exactly where to start.
user-invocable: true
argument-hint: "[date|file-path]"
allowed-tools: "Bash, Read, Glob"
---

# Resume Session

Load the last saved session state and orient fully before doing any work. Counterpart to `/save-session`.

## Usage

```
/resume-session                              — loads most recent file in ~/.claude/sessions/
/resume-session 2024-01-15                   — loads most recent session for that date
/resume-session ~/.claude/sessions/<file>    — loads a specific file
```

## Process

### Step 1: Find the session file

If no argument:
1. Check `~/.claude/sessions/`
2. Pick the most recently modified `*-session.tmp` file
3. If none found:
   ```
   No session files found in ~/.claude/sessions/
   Run /save-session at the end of a session to create one.
   ```
   Then stop.

If a date (`YYYY-MM-DD`) is provided, find matching files and load the most recently modified one.
If a file path is provided, read it directly.

### Step 2: Read the entire session file

Read the complete file. Do not summarize yet.

### Step 3: Deliver the briefing

```
SESSION LOADED: [resolved path]
════════════════════════════════════════════════

PROJECT: [project name / topic]

WHAT WE'RE BUILDING:
[2-3 sentence summary in your own words]

CURRENT STATE:
✅ Working: [count] items confirmed
🔄 In Progress: [list files in progress]
🗒️ Not Started: [list planned but untouched]

WHAT NOT TO RETRY:
[every failed approach with its reason — critical]

OPEN QUESTIONS / BLOCKERS:
[list blockers or unanswered questions]

NEXT STEP:
[exact next step if defined]
[if not defined: "No next step defined — review 'What Has NOT Been Tried Yet' before starting"]

════════════════════════════════════════════════
Ready to continue. What would you like to do?
```

### Step 4: Wait

Do NOT start working automatically. Do NOT touch any files. Wait for the user to say what to do next.

## Edge Cases

**Session file from more than 7 days ago:**
Note: "⚠️ This session is from N days ago. Things may have changed." Then proceed normally.

**Session file references files that no longer exist:**
Note: "⚠️ `path/to/file` referenced in session but not found on disk."

**Session file is empty or malformed:**
Report: "Session file found but appears empty or unreadable. Create a new one with /save-session."

## Rules

- Never modify the session file when loading — it's a read-only historical record
- "What Not To Retry" must always be shown, even if empty — too important to skip
- After resuming, run `/save-session` at the end of the new session to capture the new state
