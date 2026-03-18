---
name: incident
description: File an incident report for data loss, broken deploys, or other mishaps. Creates a timestamped report in docs/team/reports/incidents/.
argument-hint: "[title hint]"
user-invocable: true
allowed-tools: "Read, Write, Edit, Bash, Grep, Glob"
---

# Incident Report Skill

File a structured incident report when something goes wrong — data loss, broken deploy, lost work, security issue, or any event worth documenting for prevention.

## What to do

1. **Gather facts** from the current conversation:
   - What happened (the event)
   - When it happened (date/time or commit range)
   - What was affected (files, data, users)
   - Root cause (why it happened)
   - Impact (what was lost or broken)

2. **Check for prior incidents**:
   ```
   ls docs/team/reports/incidents/ 2>/dev/null || echo "No incidents directory yet"
   ```
   Assign the next sequential ID: `INC-001`, `INC-002`, etc.

3. **Create the directory if needed**:
   ```
   mkdir -p docs/team/reports/incidents
   ```

4. **Write the report** to `docs/team/reports/incidents/INC-XXX-<slug>-<YYYY-MM-DD>.md` using the template below.

5. **Report** to the user: incident ID, filename, and the safeguard recommendation.

## Template

```markdown
# INC-XXX: <Title>

| Field | Value |
|---|---|
| **Date** | YYYY-MM-DD |
| **Severity** | HIGH / MEDIUM / LOW |
| **Category** | data-loss / deploy / security / agent-error / other |
| **Status** | open / mitigated / resolved |

## What Happened

<Concise narrative of the event — what the agent/user did, in what order, and what went wrong.>

## Timeline

- `HH:MM` — <event>
- `HH:MM` — <event>

## Impact

- Files affected: <list>
- Data lost: <yes/no, description>
- Recovery possible: <yes/partial/no>

## Root Cause

<Why this happened. Be specific — not "mistake" but the exact decision chain that led here.>

## Recovery

<What was done to recover, or why recovery was not possible.>

## Safeguards

<Concrete rules, hooks, or process changes that would prevent recurrence.>

- [ ] Safeguard 1
- [ ] Safeguard 2

## Lessons Learned

<One-paragraph takeaway for future sessions.>
```

## Rules

- Always check the conversation for full context — don't ask the user to re-explain what just happened
- Be honest about agent errors — don't minimize or deflect
- Safeguards must be concrete and actionable (not "be more careful")
- If `$ARGUMENTS` is provided, use it as the title hint
- Incidents are never deleted — they're permanent records
- The value of this system is that every incident produces a concrete safeguard. Without that, it's just a log.
