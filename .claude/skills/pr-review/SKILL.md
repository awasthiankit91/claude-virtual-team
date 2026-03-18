---
name: pr-review
description: Review a pull request or branch diff against project conventions. Checks for common issues, missing tests, and security concerns.
argument-hint: "[pr-number|branch|diff]"
user-invocable: true
model: sonnet
allowed-tools: "Bash, Read, Grep, Glob"
---

# PR Review Skill

Review code changes against project conventions.

## Live context

**Changed files:**
!`git diff --name-only HEAD 2>/dev/null || echo "no uncommitted changes"`

**Current branch:**
!`git branch --show-current`

## What to do

### Get the diff

- If `$ARGUMENTS` is a PR number: `gh pr diff $ARGUMENTS`
- If `$ARGUMENTS` is a branch name: `git diff origin/main...$ARGUMENTS`
- If `$ARGUMENTS` is `diff` or empty: `git diff origin/main...HEAD`

### Review checklist

For each changed file, check:

**Security**
- No hardcoded secrets, API keys, or tokens
- Auth/authorization checks present on new endpoints
- Input validation on user-supplied data

**Code quality**
- No `console.log` in production code
- No `any` types (TypeScript) unless genuinely unavoidable
- No hardcoded magic numbers — should be in config/constants
- No commented-out code left in

**Tests**
- Changed files have corresponding test coverage
- New features have tests, not just bug fixes
- Tests are testing behavior, not implementation

**Dependencies**
- No new packages added without justification
- No `package-lock.json` / `yarn.lock` conflicts

**General**
- No unrelated changes bundled in (keep PRs focused)
- Commit messages are meaningful

### Output format

```
## PR Review: [branch/PR description]
━━━━━━━━━━━━━━━━━━━━━━

### Issues
- [CRITICAL] file:line — Description
- [HIGH] file:line — Description
- [MEDIUM] file:line — Description

### Looks Good
- [things done well]

### Summary
X issues found (Y critical, Z high)
Verdict: APPROVE / REQUEST CHANGES
```
