#!/bin/bash
# PreToolUse hook: block edits to sensitive files (.env*, credentials*, secrets*)
# Wire up in .claude/settings.json under hooks.PreToolUse
INPUT=$(cat)
FILE_PATH=$(echo "$INPUT" | jq -r '.tool_input.file_path // empty')

if [[ -z "$FILE_PATH" ]]; then
  exit 0
fi

PROTECTED=(".env" "credentials" "private-key" ".secret" "secrets")

for pattern in "${PROTECTED[@]}"; do
  case "$(basename "$FILE_PATH")" in
    ${pattern}*|*${pattern}*)
      echo "BLOCKED: Cannot edit $FILE_PATH — matches protected pattern '$pattern'" >&2
      exit 2
      ;;
  esac
done

exit 0
