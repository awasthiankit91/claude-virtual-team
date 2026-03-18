---
name: health-check
description: Quick project health check — tests, type errors, lint warnings, git status.
user-invocable: true
model: haiku
allowed-tools: Bash
---

Quick project health check:

1. Run the test suite — report pass/fail count
2. Run type checking (e.g. `npx tsc --noEmit 2>&1 | grep "error" | wc -l`) — report error count
3. Run lint — report warning count
4. `git status --short` — report uncommitted changes count
5. Report as a table: Check | Status | Count

Adapt the commands to the project's stack. For a TypeScript project:
- Tests: `npm run test` or `npm run test:run`
- Types: `npx tsc --noEmit`
- Lint: `npm run lint`

Flag anything with a non-zero count as needing attention.
