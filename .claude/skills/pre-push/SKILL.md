---
name: pre-push
description: Run pre-push checks — tests, lint, diff summary, secret scan. Use before pushing to remote.
user-invocable: true
model: sonnet
allowed-tools: Bash, Grep, Read
---

Run these checks before pushing:

1. **Tests** — run the full test suite. All tests must pass. Block push if any fail.
2. **Lint** — report only NEW warnings in files changed vs origin/main
3. **Diff summary** — `git diff --stat origin/main` — summarize what's going out (files changed, lines added/removed)
4. **Secret scan** — flag any `.env` files, tokens, API keys, or large binaries accidentally staged
5. **Go/no-go** — give a clear recommendation: PUSH or HOLD (with reason)

If tests fail or secrets are found: HOLD. Otherwise: PUSH.
