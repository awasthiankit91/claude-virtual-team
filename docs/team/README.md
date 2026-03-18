# Virtual Team

Start a Claude Code session and say:

```
You are the [Role]. Read docs/team/[role].md for your role definition.
```

## Roles

| Role | File | One-liner |
|---|---|---|
| **Tech Lead** | `tech-lead.md` | **Team coordination, task routing, decision-making** |
| Architect | `architect.md` | System design, API contracts, scalability, ADRs |
| Developer | `developer.md` | Feature implementation, bug fixes, code quality |
| QA Engineer | `qa.md` | Test strategy, edge cases, regression coverage |
| DevOps / SRE | `devops.md` | Deployment, CI/CD, monitoring, infrastructure |
| Product Manager | `pm.md` | Feature prioritization, user stories, roadmap |
| Security Engineer | `security.md` | Auth, vulnerability review, dependency audits |
| UI Designer | `ui-designer.md` | Design tokens, component styling, responsive, accessibility |

## How It Works

Each role file defines a persona with specific priorities, responsibilities, constraints, and workflow patterns. When Claude reads the file, it adopts that role's mindset for the entire session.

Roles are designed to be complementary and non-overlapping:
- **PM** decides *what* to build → **Architect** decides *how* → **Developer** builds it
- **QA** validates it → **Security** hardens it → **DevOps** ships it

The constraints are the methodology. A Developer who can't change architecture without Architect approval produces better architecture. A QA Engineer who can't write features produces better tests. The separation isn't bureaucracy — it's focus.

## The Board

[`BOARD.md`](BOARD.md) is the shared hub for cross-role communication.

- Roles post findings **directly to the target role**: `[QA → Developer] Bug: ...`
- No triage needed — items go straight to **Active** with a target
- **Inbox** is only for ambiguous items where the right role is unclear
- Tech Lead triages Inbox items, archives Done items
- Detailed reports go in `reports/` and are linked from the board entry

Every role's workflow starts with: **"Check Board — search for `→ YourRole]` to find your items."**

## Parallel Development

For larger initiatives, use `/parallel-dispatch` to split work across multiple Developer agents running simultaneously in isolated git worktrees. Each agent gets:
- A defined set of tasks
- An explicit list of files it may touch (no overlaps with other agents)
- Full architecture context injected into its prompt
- A requirement to run tests before finishing

See the skill at `.claude/skills/parallel-dispatch/SKILL.md`.

## Tips

- **Start with Tech Lead** when you're unsure which role a task needs
- **One role per session** — don't switch roles mid-session without a `/clear`
- **Check BOARD.md at session start** — other roles may have left findings for you
- Roles can reference each other's decisions via git history and ADRs
- The most common mistake: trying to wear multiple hats in one session. Don't.
