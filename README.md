# Claude Virtual Team

A methodology for running a structured, multi-role AI engineering team using Claude Code.

**One developer. 195,000 lines of TypeScript. 2,054 passing tests. 24 days.**

That's what this system produced on [Verdikt](https://verdikt.ca) — a production-grade trading platform built solo, evenings and weekends, using the virtual team methodology documented here.

---

## The Problem

Most developers use AI coding tools as smart autocomplete. They get maybe a 20–30% productivity boost. The ceiling is low because the approach is wrong.

The bottleneck isn't typing speed — it's cognitive load. You can't be the architect, developer, QA engineer, security reviewer, and product manager at the same time. When one person wears every hat, the hats fight each other. Features get built before they're scoped. Code gets shipped before it's tested. Architecture decisions get made in the middle of implementation.

AI doesn't fix this by default. It just makes the same mistakes faster.

## The Solution: Role Separation

Define explicit roles. Give each role a mindset, responsibilities, constraints, and a workflow. When you start a Claude Code session, you pick one role and it stays in that role for the entire session.

The Tech Lead doesn't write code. The Developer doesn't change architecture. The QA Engineer doesn't implement features. The constraints aren't arbitrary — they're what prevent one role's instincts from corrupting another role's work.

The result is a team that operates like a real engineering org, not a solo developer with a chatbot.

---

## The Team

| Role | File | Responsibility |
|---|---|---|
| **Tech Lead** | `docs/team/tech-lead.md` | Task routing, decision-making, board ownership |
| **Architect** | `docs/team/architect.md` | System design, ADRs, API contracts |
| **Developer** | `docs/team/developer.md` | Feature implementation, bug fixes |
| **QA Engineer** | `docs/team/qa.md` | Testing strategy, edge cases, regression |
| **Product Manager** | `docs/team/pm.md` | Scope, user stories, prioritization |
| **Security Engineer** | `docs/team/security.md` | Auth, vulnerability review, dependency audits |
| **DevOps / SRE** | `docs/team/devops.md` | Deployment, CI/CD, monitoring |
| **UI Designer** | `docs/team/ui-designer.md` | Design tokens, components, accessibility |

Start a Claude Code session and say:

```
You are the Tech Lead. Read docs/team/tech-lead.md for your role definition.
```

---

## How Work Flows

```
User request
    ↓
Tech Lead (triage + route)
    ↓
PM (scope the feature) → Architect (design it) → Developer (build it)
    ↓                                                    ↓
  QA (test it) ←————————————————————————————————————————
    ↓
Security (harden it) → DevOps (ship it)
```

Not every task needs all roles. A bug fix goes straight to Developer → QA. A new feature follows the full chain. The Tech Lead decides.

### The Board

`docs/team/BOARD.md` is the shared communication hub. Every role posts findings to the board with a target role:

```
[QA → Developer] Bug: Payment form doesn't validate empty card number
[Security → Developer] HIGH: JWT token stored in localStorage, should be httpOnly cookie
[Architect → Developer] Design: New notification service — see ADR-007
```

Every session starts with: **"Check the board for items assigned to my role."**

---

## Parallel Development

For larger initiatives, the Tech Lead can dispatch multiple developer agents in parallel, each working in an isolated git worktree.

```
/parallel-dispatch
```

This skill:
1. Analyzes board items for parallelizable work (no shared file dependencies)
2. Builds a boundary matrix showing each agent's file ownership
3. Launches 2–3 agents simultaneously in isolated worktrees
4. Tracks progress and reports results

The key constraint: **file boundaries must be non-overlapping**. Two agents cannot touch the same file. The Tech Lead enforces this before launching.

---

## The CLAUDE.md Contract

The `CLAUDE.md` file at the repo root is the operating contract for all agents. It contains:

- Stack and architecture conventions
- What agents are **never allowed to do** (the most important part)
- Compact rules that survive context window compression
- Model routing (which model for which task)

The compact rules section is critical. When a long session gets compressed, most context is lost — but the compact rules are always re-read. Every rule that matters must survive compression.

See `CLAUDE.md` in this repo for an annotated example.

---

## Skills

Skills are slash commands that encode recurring workflows. They live in `.claude/skills/<name>/SKILL.md`.

**Team System**

| Skill | Command | What it does |
|---|---|---|
| Session Start | `/session-start` | Load role, check board, summarize active work |
| Dev Agent | `/dev-agent [task]` | Launch a developer agent in an isolated worktree |
| Parallel Dispatch | `/parallel-dispatch` | Dispatch multiple agents in parallel with boundary enforcement |
| Incident | `/incident [title]` | File a structured incident report with safeguards |
| Board Update | `/board-update` | Add/move/close items on the shared board |
| Audit Check | `/audit-check [check\|cleanup] [domain]` | Review open audit findings and their resolution status |

**Code Workflow**

| Skill | Command | What it does |
|---|---|---|
| Plan | `/plan <what to build>` | Restate requirements, assess risks, create step-by-step plan — WAITS for confirmation before any code |
| TDD | `/tdd <what to implement>` | Enforce RED→GREEN→REFACTOR with 80%+ coverage |
| Code Review | `/code-review` | Security + quality review of uncommitted changes |
| Checkpoint | `/checkpoint [create\|verify\|list] [name]` | Snapshot workflow state for safe rollback |
| Diff Review | `/diff-review` | Review staged diff before committing |
| PR Review | `/pr-review` | Review a pull request before merge |
| Pre-Push | `/pre-push` | Full verification suite before pushing |
| Ship | `/ship` | End-to-end shipping sequence with checks |
| Health Check | `/health-check` | Confirm tests, build, and lint all pass |
| Refactor Clean | `/refactor-clean` | Safely identify and remove dead code with test verification |
| Skill Create | `/skill-create` | Generate SKILL.md files from git history patterns |

**Session Lifecycle**

| Skill | Command | What it does |
|---|---|---|
| Save Session | `/save-session` | Capture session state to `~/.claude/sessions/` for resumption |
| Resume Session | `/resume-session [date\|path]` | Load last session state and brief the new session |
| Daily | `/daily` | Generate daily ship log |
| Retro | `/retro` | Weekly retrospective |
| Last Call | `/lastcall` | End-of-day debrief (Bourdain energy, brutally honest) |

**Utilities**

| Skill | Command | What it does |
|---|---|---|
| Aside | `/aside <question>` | Answer a side question mid-task without losing current context |
| Learn | `/learn <pattern>` | Save a reusable pattern or decision to persistent memory |
| Screenshot | `/screenshot` | View latest Desktop screenshot and describe it |

---

## Agents

Specialized agents in `.claude/agents/` that can be invoked by the main session or by skills:

| Agent | Model | Role |
|---|---|---|
| `planner` | Opus | Deep implementation planning with phased breakdown |
| `code-reviewer` | Sonnet | Code quality + security review with severity-ranked findings |
| `security-reviewer` | Sonnet | OWASP Top 10, secrets detection, input validation |
| `refactor-cleaner` | Sonnet | Dead code analysis and safe removal |
| `doc-updater` | Haiku | Codemap generation and documentation sync |

---

## Hooks

Hooks run automatically on tool calls to enforce rules that can't be trusted to prompt instructions alone.

- **PreToolUse** — blocks edits to `.env`, credentials, and other sensitive files; warns on large edits (>30 lines removed); blocks destructive git commands
- **SessionStart** — loads last session state into context automatically
- **Stop** — saves session state to `~/.claude/projects/*/memory/last-session.md`
- **PreCompact** — reminds Claude to re-read compact rules before context compression

See `.claude/hooks/` and `.claude/settings.json` for implementations.

---

## Proof of Concept

This system was used to build [Verdikt](https://verdikt.ca) — a momentum trading signals platform:

- **24 days** of development (Feb 21 – Mar 16, 2026)
- **195,000 lines** of TypeScript + CSS
- **2,054 passing tests** across 110 suites
- **556 commits**
- **52 research rounds** with documented results (including negative results)
- **5 incidents** documented, each producing a concrete safeguard
- **0 architectural regressions** — the Architect role held the line throughout

Stack: NestJS + Next.js + MongoDB + Redis, deployed on Railway + Vercel.

---

## Getting Started

1. **Copy the role files** into your project's `docs/team/` directory
2. **Adapt each role** to your stack — replace the stack-specific sections with your own conventions
3. **Copy `CLAUDE.md`** into your repo root and fill in your compact rules
4. **Copy the skills** into `.claude/skills/` and adapt the commands to your project's test/build scripts
5. **Copy the hooks** into `.claude/hooks/` and wire them up in `.claude/settings.json`
6. **Create `docs/team/BOARD.md`** — start with just the Active and Inbox sections
7. Start a session as the Tech Lead and triage your first board item

The fastest path: start with just three roles — Tech Lead, Developer, QA. Add more as your project grows.

---

## Adapting to Your Stack

The role files in this repo reference a TypeScript/Node.js stack. To adapt:

- Replace stack-specific commands (`npm run test:api`, etc.) with your equivalents
- Replace file path conventions with your project structure
- Keep the role mindsets, constraints, and workflow patterns intact — those are the methodology, not the implementation

The role constraints are the most important thing to preserve. They exist because the constraints are what prevent roles from colliding.

---

## License

MIT. Use it, adapt it, ship something remarkable.
