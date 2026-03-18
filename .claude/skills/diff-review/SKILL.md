---
name: diff-review
description: Review uncommitted changes for common issues — console.log, hardcoded values, any types, missing error handling.
user-invocable: true
model: sonnet
allowed-tools: Bash, Read, Grep
---

Review my uncommitted changes:

1. Run `git diff` for staged + unstaged changes
2. For each changed file, check:
   - Any `console.log` left in production code (should use a logger)
   - Any hardcoded magic numbers or strings that should be in config/constants
   - Any `any` types that could be narrowed (TypeScript)
   - Any obvious missing error handling (unhandled promise rejections, missing try/catch)
   - Any secrets or API keys accidentally included
   - Any TODO/FIXME comments that should be tracked on the board instead
3. Give a brief review with file:line references for anything found
4. End with: clean (nothing found) or a list of issues to address before committing
