#!/bin/bash
# SessionStart hook: inject last session context at the start of a new session.
# Fires automatically when Claude Code starts a session.
# Skips on /resume (already has context) and /clear (intentional reset).
# Stdin: JSON with session_id, source (startup|resume|clear)

INPUT=$(cat)
SOURCE=$(echo "$INPUT" | jq -r '.source // "startup"')

# Skip on resume (already has context) or clear (intentional reset)
if [[ "$SOURCE" == "resume" || "$SOURCE" == "clear" ]]; then
  exit 0
fi

# Resolve memory dir the same way session-save.sh does
PROJECT_DIR="${CLAUDE_PROJECT_DIR:-$(pwd)}"
RELATIVE=$(echo "$PROJECT_DIR" | sed "s|$HOME/||" | tr '/' '-')
MEMORY_DIR="$HOME/.claude/projects/-${RELATIVE}/memory"
SESSION_FILE="$MEMORY_DIR/last-session.md"

# Inject last session summary if it exists
if [[ -f "$SESSION_FILE" ]]; then
  echo "--- Last Session Context ---"
  cat "$SESSION_FILE"
  echo ""
fi

exit 0
