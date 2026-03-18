---
name: plan
description: Restate requirements, assess risks, and create a step-by-step implementation plan. WAITS for user confirmation before touching any code.
user-invocable: true
argument-hint: "<what to build>"
allowed-tools: "Read, Bash, Glob, Grep"
---

# Plan

Create a comprehensive implementation plan before writing any code. Invokes the `planner` agent (if configured) or runs inline.

## When to Use

- Starting a new feature
- Making significant architectural changes
- Complex refactoring that touches multiple files
- Requirements are unclear or ambiguous

## Process

1. **Restate requirements** — Clarify what needs to be built in your own words
2. **Architecture review** — Analyze existing codebase, identify affected components
3. **Break into phases** — Specific steps with file paths, dependencies, risk levels
4. **Identify risks** — Surface blockers before writing a line of code
5. **WAIT** — Present the plan and wait for explicit user confirmation before proceeding

## Plan Format

```markdown
# Implementation Plan: [Feature Name]

## Overview
[2-3 sentence summary]

## Requirements
- [Requirement 1]
- [Requirement 2]

## Architecture Changes
- [file path] — [what changes and why]

## Implementation Steps

### Phase 1: [Phase Name]
1. **[Step Name]** (File: path/to/file)
   - Action: Specific action
   - Why: Reason
   - Dependencies: None / Requires step X
   - Risk: Low/Medium/High

### Phase 2: ...

## Testing Strategy
- Unit tests: [what to test]
- Integration tests: [flows to test]

## Risks & Mitigations
- **Risk**: [description] — Mitigation: [how to address]

## Success Criteria
- [ ] Criterion 1
- [ ] Criterion 2

**WAITING FOR CONFIRMATION**: Proceed with this plan? (yes/no/modify)
```

## Rules

- **Never write code until the user confirms** — say "yes", "proceed", or equivalent
- Be specific: exact file paths, function names, not vague descriptions
- Each phase should be independently deliverable
- If the plan requires >3 phases, ask if the user wants to scope it down first
- If requirements are ambiguous, ask ONE clarifying question before planning

## After Confirmation

Proceed phase by phase. After each phase, briefly confirm what was done before moving to the next.
