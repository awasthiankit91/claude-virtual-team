---
name: tdd
description: Enforce test-driven development — scaffold interfaces, write failing tests first, implement minimally to pass, refactor, verify 80%+ coverage.
user-invocable: true
argument-hint: "<what to implement>"
allowed-tools: "Read, Write, Edit, Bash, Glob, Grep"
---

# TDD

Enforce the RED → GREEN → REFACTOR cycle for new code. Tests come first, always.

## TDD Cycle

```
RED      → Write a failing test
GREEN    → Write minimal code to pass
REFACTOR → Improve code, keep tests passing
REPEAT   → Next scenario
```

## Process

### Step 1: Scaffold interfaces (SCAFFOLD)

Define types/interfaces/function signatures first. Throw `NotImplementedError` or equivalent in the body. No logic yet.

### Step 2: Write failing tests (RED)

Write tests that:
- Cover the happy path
- Cover edge cases (null, empty, zero, max values)
- Cover error conditions
- Cover boundary values

Run the tests. **Verify they FAIL.** If they pass, your scaffold is wrong.

### Step 3: Implement minimally (GREEN)

Write the smallest amount of code that makes all tests pass. No extras. No optimization. Just green.

Run the tests. Verify they **all pass**.

### Step 4: Refactor (REFACTOR)

Improve readability, extract constants, reduce duplication — while keeping tests green.

Run the tests again after every change.

### Step 5: Check coverage

```bash
# Example — adapt to your test runner
npm test -- --coverage
```

Target: **80% minimum**. 100% for financial, auth, and security-critical code.

If below 80%, add more tests for uncovered branches and repeat from Step 2.

## Best Practices

**DO:**
- Write the test FIRST, before any implementation
- Run tests and verify they FAIL before implementing
- Write minimal code to make tests pass
- Refactor only after tests are green
- Add edge cases and error scenarios

**DON'T:**
- Write implementation before tests
- Skip running tests after each change
- Write too much code at once
- Test implementation details (test behavior, not internals)
- Mock everything (prefer integration tests for I/O)

## Test Types

**Unit tests** — function-level: happy path, edges, errors, boundaries

**Integration tests** — API endpoints, database operations, external service calls

**E2E tests** — critical user flows, multi-step processes (use `/ship` flow for full verification)

## Coverage Requirements

| Code Type | Minimum Coverage |
|-----------|-----------------|
| All code | 80% |
| Financial calculations | 100% |
| Authentication logic | 100% |
| Security-critical code | 100% |
| Core business logic | 100% |

## Integration with Other Skills

- Run `/plan` first to understand what to build
- Run `/code-review` after implementation to catch issues
- Run `/health-check` to confirm full suite still passes
