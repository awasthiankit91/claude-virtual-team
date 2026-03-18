---
name: learn
description: Save a pattern or insight to persistent project memory. Usage: /learn <pattern> or /learn --prune to trim old entries.
user-invocable: true
model: haiku
allowed-tools: Read, Edit, Write, Bash
---

Save a pattern or insight to the project's persistent memory file.

## Instructions

1. Determine the memory file path:
   ```bash
   PROJECT_DIR="${CLAUDE_PROJECT_DIR:-$(pwd)}"
   RELATIVE=$(echo "$PROJECT_DIR" | sed "s|$HOME/||" | tr '/' '-')
   MEMORY_FILE="$HOME/.claude/projects/-${RELATIVE}/memory/patterns.md"
   ```

2. If `$ARGUMENTS` is `--prune`:
   - Read `patterns.md`
   - Remove entries older than 30 days
   - Rewrite the file, report how many were removed
   - Done

3. Otherwise, auto-detect the category from the content:
   - `debugging` — error resolutions, root causes, fix descriptions
   - `workflow` — process insights, tool tips, session management
   - `architecture` — design decisions, patterns chosen, rationale
   - `config` — safe parameter values, validated defaults
   - `general` — anything else worth remembering

4. Create the memory directory if it doesn't exist:
   ```bash
   mkdir -p "$(dirname "$MEMORY_FILE")"
   ```

5. Append one entry to `patterns.md` in this exact format:

```
### [CATEGORY] — YYYY-MM-DD
PATTERN_TEXT
```

6. Confirm: "Saved [category] pattern to patterns.md"

## Rules

- Never edit or remove existing entries (except `--prune`)
- Keep the pattern text exactly as the user wrote it — don't rephrase or summarize
- One entry per invocation
- The goal is a searchable log of things you've learned working on this project — not a todo list
