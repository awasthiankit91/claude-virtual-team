#!/bin/bash
# Stop hook: capture session state to last-session.md in project memory dir.
# Fires automatically when a Claude Code session ends.
# Stdin: JSON with transcript_path, session_id, cwd

INPUT=$(cat)

# Resolve project dir from cwd in the hook payload, falling back to CLAUDE_PROJECT_DIR
PROJECT_DIR=$(echo "$INPUT" | jq -r '.cwd // empty')
if [[ -z "$PROJECT_DIR" ]]; then
  PROJECT_DIR="${CLAUDE_PROJECT_DIR:-$(pwd)}"
fi

# Derive a memory dir path based on the project directory
# Mirrors how Claude Code names project memory dirs: replace / with - after $HOME
RELATIVE=$(echo "$PROJECT_DIR" | sed "s|$HOME/||" | tr '/' '-')
MEMORY_DIR="$HOME/.claude/projects/-${RELATIVE}/memory"
OUTPUT="$MEMORY_DIR/last-session.md"

TRANSCRIPT=$(echo "$INPUT" | jq -r '.transcript_path // empty')
if [[ -z "$TRANSCRIPT" || ! -f "$TRANSCRIPT" ]]; then
  exit 0
fi

# Gather context
BRANCH=$(cd "$PROJECT_DIR" && git branch --show-current 2>/dev/null || echo "unknown")
TIMESTAMP=$(date '+%Y-%m-%d %H:%M')

# Files touched this session (uncommitted changes)
FILES_TOUCHED=$(cd "$PROJECT_DIR" && git diff --name-only HEAD 2>/dev/null | head -20)

# Count user messages in transcript
LAST_MESSAGES=$(grep -o '"type":"human"' "$TRANSCRIPT" 2>/dev/null | wc -l | tr -d ' ')

# Extract recent user messages
USER_SUMMARY=""
if command -v jq &>/dev/null && [[ -f "$TRANSCRIPT" ]]; then
  USER_SUMMARY=$(jq -r 'select(.type == "human") | .message.content[]? | select(.type == "text") | .text' "$TRANSCRIPT" 2>/dev/null | tail -10 | head -c 2000)
fi

# Extract last assistant message for key decisions/open items
LAST_ASSISTANT=$(jq -r 'select(.type == "assistant") | .message.content[]? | select(.type == "text") | .text' "$TRANSCRIPT" 2>/dev/null | tail -c 1500)

# Write structured summary
mkdir -p "$MEMORY_DIR"
cat > "$OUTPUT" << HEREDOC
## Session
- **Date:** $TIMESTAMP
- **Branch:** $BRANCH
- **Messages:** ~$LAST_MESSAGES user messages

## Branch
\`$BRANCH\`

## Files Touched
$(if [[ -n "$FILES_TOUCHED" ]]; then echo "$FILES_TOUCHED" | sed 's/^/- /'; else echo "- (none)"; fi)

## Recent User Messages
$(if [[ -n "$USER_SUMMARY" ]]; then echo "$USER_SUMMARY" | tail -5 | sed 's/^/> /'; else echo "> (none captured)"; fi)

## Key Decisions
$(echo "$LAST_ASSISTANT" | grep -iE 'decision|chose|decided|approach|strategy|will use|going with' | head -5 | sed 's/^/- /' || echo "- (review transcript for details)")

## Open Items
$(echo "$LAST_ASSISTANT" | grep -iE 'TODO|next|remaining|still need|blocked|open item' | head -5 | sed 's/^/- /' || echo "- (review transcript for details)")
HEREDOC

exit 0
