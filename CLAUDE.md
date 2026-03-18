# CLAUDE.md — [Your Project Name]

> This is an annotated template. Replace bracketed sections with your own stack and conventions.
> The structure — especially the Compact Instructions section — is the methodology.

---

## Stack

- **Backend**: [e.g., NestJS, Express, Django, Rails]
- **Frontend**: [e.g., Next.js, React, Vue]
- **Database**: [e.g., PostgreSQL, MongoDB, MySQL]
- **Cache**: [e.g., Redis, Memcached]
- **Auth**: [e.g., JWT, sessions, OAuth]

## Monorepo Structure (if applicable)

```
apps/
  api/         ← backend (port XXXX)
  web/         ← frontend (port XXXX)
packages/
  shared/      ← shared types and utilities
```

## Dev Commands

```bash
[your test command]     # Run all tests
[your dev command]      # Start development server
[your build command]    # Build for production
```

## Do NOT

> These are the most important lines in this file. Every rule here exists because something went wrong without it.

- [List things agents must never do in your codebase]
- Never modify auth/middleware/guards without explicit approval
- Never commit files containing API keys, tokens, or secrets
- Never run destructive git commands without explicit approval (`git reset --hard`, `git clean -f`)
- Never modify production infrastructure config without explicit approval
- Never install new dependencies without documenting the rationale

## Session Hygiene

- **Clear between unrelated tasks** — run `/clear` before switching domains. A fresh context with a sharp prompt outperforms a long session with accumulated corrections.
- **Name sessions** — use a consistent naming convention so you can resume work across tabs.

## Model Routing

When spawning subagents via the Task tool, pick the cheapest model that fits:

- **Haiku** — file search, reading configs, simple lookups, status checks
- **Sonnet** — standard coding (single-file edits, tests, bug fixes, refactors)
- **Opus** — architecture decisions, multi-file refactors, complex debugging, security review

Default to **Sonnet** when unsure.

---

## Compact Instructions

> **CRITICAL: These rules MUST be followed even after context compaction. Re-read this section if unsure.**
>
> Context compaction discards most of a long session's history. These rules are what survive.
> If a rule matters, it belongs here. Keep this section to 15 rules or fewer.

1. **[Rule 1]** — [What it is and why it exists]
2. **[Rule 2]** — [What it is and why it exists]
3. **[Rule 3]** — [What it is and why it exists]
4. **Dispatch file boundaries** — During parallel dev work, each developer has assigned files. Never modify files outside your boundary.
5. **Never discard unrelated working tree changes** — `git add` only your specific files by name. (`git checkout --` and `git restore` are blocked by PreToolUse hook.)
6. **Agent isolation** — Parallel agents use `isolation: "worktree"` and MUST be dispatched from the main repo.
7. **No collateral removal** — Don't remove existing code unrelated to your task. Edit surgically.
8. **[Add your stack-specific rules here]**

---

## How to Write Good Compact Rules

Each compact rule should answer: **what** must/must not happen, and **why** (or the consequence of violating it).

Bad: "Be careful with the database."
Good: "Never run migration scripts against production without explicit approval — we had a data loss incident (INC-003) from an auto-migration that ran on startup."

The "why" is what survives context compaction in spirit even when the exact words are forgotten.
