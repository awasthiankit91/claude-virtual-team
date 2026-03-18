---
name: skill-create
description: Analyze local git history to extract coding patterns and generate SKILL.md files that teach Claude your team's conventions.
user-invocable: true
argument-hint: "[--commits N] [--output ./path]"
allowed-tools: "Bash, Read, Write, Grep, Glob"
---

# Skill Create

Analyze your repository's git history to extract coding patterns and generate SKILL.md files that teach Claude your team's practices. Useful for onboarding Claude to an existing codebase.

## Usage

```bash
/skill-create                    # Analyze current repo (last 200 commits)
/skill-create --commits 100      # Analyze last N commits
/skill-create --output ./skills  # Custom output directory (default: .claude/skills/)
```

## Process

### Step 1: Gather Git Data

```bash
# Recent commits with file changes
git log --oneline -n 200 --name-only --pretty=format:"%H|%s|%ad" --date=short

# Files changed most frequently
git log --oneline -n 200 --name-only | grep -v "^$" | grep -v "^[a-f0-9]" | sort | uniq -c | sort -rn | head -20

# Commit message patterns
git log --oneline -n 200 | cut -d' ' -f2- | head -50
```

### Step 2: Detect Patterns

| Pattern | Detection |
|---------|-----------|
| Commit conventions | Regex on messages (feat:, fix:, chore:) |
| File co-changes | Files that always change together |
| Workflow sequences | Repeated file change patterns |
| Architecture | Folder structure and naming conventions |
| Testing patterns | Test file locations, naming, coverage |

### Step 3: Generate SKILL.md

Output to `.claude/skills/<repo-name>-patterns/SKILL.md`:

```markdown
---
name: <repo-name>-patterns
description: Coding patterns extracted from <repo-name> git history
---

# <Repo Name> Patterns

## Commit Conventions
[detected patterns]

## Code Architecture
[detected folder structure]

## Workflows
[detected repeating file change patterns — e.g., "adding a feature always touches X, Y, Z"]

## Testing Patterns
[detected test conventions]
```

## Rules

- Only generate patterns with strong signal (appear 3+ times in history)
- Do not invent patterns — only report what the data shows
- After generating, show the file to the user and ask: "Does this accurately reflect how your team works? Anything to correct?"
- The generated skill is a starting point — edit it to add nuance the git log can't capture
