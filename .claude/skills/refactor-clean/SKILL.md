---
name: refactor-clean
description: Safely identify and remove dead code with test verification at each step. Uses knip, depcheck, ts-prune, vulture, or grep-based analysis depending on project type.
user-invocable: true
allowed-tools: "Read, Edit, Bash, Glob, Grep"
---

# Refactor Clean

Safely identify and remove dead code. Test verification at every step — no deletions without a green baseline first.

## Step 1: Detect Dead Code

Run analysis tools based on project type:

| Tool | Finds | Command |
|------|-------|---------|
| knip | Unused exports, files, dependencies | `npx knip` |
| depcheck | Unused npm dependencies | `npx depcheck` |
| ts-prune | Unused TypeScript exports | `npx ts-prune` |
| vulture | Unused Python code | `vulture src/` |
| deadcode | Unused Go code | `deadcode ./...` |

If no tool is available, use Grep to find exports with zero imports manually.

## Step 2: Categorize by Safety Tier

| Tier | Examples | Action |
|------|----------|--------|
| **SAFE** | Unused utilities, test helpers, internal functions | Delete with confidence |
| **CAUTION** | Components, API routes, middleware | Verify no dynamic imports or external consumers |
| **DANGER** | Config files, entry points, type definitions | Investigate before touching |

## Step 3: Safe Deletion Loop

For each SAFE item:

1. **Run full test suite** — establish baseline (all green)
2. **Delete the dead code** — surgical edit
3. **Re-run test suite** — verify nothing broke
4. **If tests fail** — immediately revert (`git checkout -- <file>`) and skip this item
5. **If tests pass** — move to next item

## Step 4: Handle CAUTION Items

Before deleting:
- Search for dynamic imports: `import()`, `require()`, `__import__`
- Search for string references: route names, component names in configs
- Check if exported from a public package API
- Verify no external consumers

## Step 5: Consolidate Duplicates

After removing dead code:
- Near-duplicate functions (>80% similar) — merge into one
- Redundant type definitions — consolidate
- Wrapper functions that add no value — inline them

## Step 6: Summary

```
Dead Code Cleanup
──────────────────────────────
Deleted:   12 unused functions
           3 unused files
           5 unused dependencies
Skipped:   2 items (tests failed)
Saved:     ~450 lines removed
──────────────────────────────
All tests passing ✅
```

## Rules

- **Never delete without running tests first** — baseline required
- **One deletion at a time** — atomic changes make rollback easy
- **Skip if uncertain** — better to keep dead code than break production
- **Don't refactor while cleaning** — separate concerns: clean first, refactor later
- **Never run during active feature development or before deploys**
