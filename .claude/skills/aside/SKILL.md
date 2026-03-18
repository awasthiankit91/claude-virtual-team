---
name: aside
description: Answer a side question mid-task without losing current context. Resumes the main task automatically after answering.
user-invocable: true
argument-hint: "<your question>"
allowed-tools: "Read, Bash, Glob, Grep"
---

# Aside

Ask a question mid-task and get an immediate, focused answer — then continue right where you left off. The current task, files, and context are never modified.

## When to Use

- You're curious about something while Claude is working and don't want to lose momentum
- You need a quick explanation of code Claude is currently editing
- You want a second opinion on a decision without derailing the task
- You need to understand an error, concept, or pattern before Claude proceeds

## Process

### Step 1: Freeze the current task state

Before answering, note:
- What is the active task?
- What step was in progress?
- What was about to happen next?

Do NOT touch, edit, create, or delete any files during the aside.

### Step 2: Answer directly

Lead with the answer. Keep it short. If the question is about current code, reference it precisely (file path + line number). If answering requires reading a file, read it — but read only, never write.

Format:

```
ASIDE: [restate the question briefly]

[Your answer here]

— Back to task: [one-line description of what was being done]
```

### Step 3: Resume

After answering, immediately continue the active task from the exact point it was paused. Do not ask for permission to resume unless the answer revealed a blocker.

## Edge Cases

**Question reveals a problem with the current approach:**
```
ASIDE: [answer]

⚠️ Note: This suggests [issue] with the current approach. Want to address this before continuing, or proceed as planned?
```
Wait for decision before resuming.

**Question is actually a direction change:**
```
ASIDE: That sounds like a direction change, not just a side question.
Do you want to:
  (a) Answer as information only and keep the current plan
  (b) Pause the current task and change approach
```

**No active task:**
```
ASIDE: [answer]

— Back to task: no active task to resume
```

## Rules

- Never modify files during an aside — read-only access only
- The aside is a conversation pause, not a new task — the original task must resume
- If an aside sparks a larger discussion, finish the current task first unless it reveals a blocker
