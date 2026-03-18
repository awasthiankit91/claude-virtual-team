---
name: code-review
description: Security and quality review of uncommitted changes. Flags CRITICAL (secrets, injection, XSS) and HIGH (large functions, missing error handling) issues before commit.
user-invocable: true
allowed-tools: "Bash, Read, Glob, Grep"
---

# Code Review

Comprehensive security and quality review of all uncommitted changes. Run before every commit or PR.

## Process

1. Get changed files: `git diff --name-only HEAD`
2. For each changed file, read it in context (not in isolation — read surrounding code too)
3. Apply the checklist below
4. Report findings by severity

## Review Checklist

### Security — CRITICAL (block commit)

- Hardcoded credentials, API keys, tokens, connection strings
- SQL injection via string concatenation instead of parameterized queries
- XSS via unescaped user input rendered in HTML
- Path traversal via user-controlled file paths without sanitization
- CSRF vulnerabilities on state-changing endpoints
- Missing auth checks on protected routes
- Insecure dependencies (known CVEs)
- Sensitive data (tokens, passwords, PII) in logs

### Code Quality — HIGH (warn)

- Functions > 50 lines — split into smaller, focused functions
- Files > 800 lines — extract modules by responsibility
- Nesting depth > 4 levels — use early returns, extract helpers
- Missing error handling — unhandled promise rejections, empty catch blocks
- Mutation patterns — prefer immutable operations (spread, map, filter)
- `console.log` statements — remove debug logging before merge
- New code paths without test coverage
- Dead code — commented-out code, unused imports, unreachable branches

### Best Practices — MEDIUM

- TODO/FIXME without issue numbers
- Missing documentation for public APIs
- Magic numbers without explanation
- Inconsistent formatting

## Report Format

```
[CRITICAL] Hardcoded API key in source
File: src/api/client.ts:42
Issue: API key exposed — will be in git history
Fix: Move to environment variable, add to .gitignore/.env.example

  const apiKey = "sk-abc123";          // BAD
  const apiKey = process.env.API_KEY;  // GOOD
```

## Summary Block

End every review with:

```
Review Summary
──────────────────────────────
CRITICAL  0  ✅
HIGH      2  ⚠️
MEDIUM    3  ℹ️
LOW       1  📝

Verdict: WARNING — 2 HIGH issues should be resolved before merge.
```

## Approval Criteria

- **Approve**: No CRITICAL or HIGH issues
- **Warning**: HIGH issues only (can merge with caution)
- **Block**: CRITICAL issues — must fix before merge

## Rules

- Do NOT report issues you are less than 80% confident about
- Do NOT flag stylistic preferences unless they violate project conventions
- Do NOT flag issues in unchanged code unless they are CRITICAL security issues
- DO consolidate similar issues ("5 functions missing error handling" not 5 separate findings)
