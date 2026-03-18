---
name: screenshot
description: View the latest screenshot from the Desktop and describe what you see.
user-invocable: true
allowed-tools: Bash, Read, Glob
---

View the latest screenshot from the Desktop:

1. Find the most recent screenshot:
   - macOS: `ls -t ~/Desktop/Screenshot* 2>/dev/null | head -1`
   - Linux: `ls -t ~/Desktop/*.png 2>/dev/null | head -1`
2. Read/view that file using the Read tool (supports images)
3. Describe what you see and ask the user what they want to do about it

If no screenshot is found, ask the user to provide the path directly.
