# ⌨️ Slash Commands — Worked Example

A `/fix-issue` command that pulls a GitHub issue, plans a fix, and implements it.

## 1. Create the file

`.claude/commands/fix-issue.md`

```markdown
---
description: Fetch a GitHub issue, plan a fix, and implement it
argument-hint: [issue-number]
allowed-tools: Bash(gh issue view:*), Read, Grep, Glob, Edit, Write
model: sonnet
---

We are fixing GitHub issue #$1.

## Issue details
!`gh issue view $1`

## Your task
1. Summarize the issue in one sentence and restate the expected behavior.
2. Locate the relevant code (use Grep/Glob) and explain the root cause.
3. Implement the fix with the smallest reasonable change.
4. Add or update a test that would fail without your fix.
5. Report what you changed and how to verify it.

Do not commit or push — leave that to me.
```

## 2. How it works

- `$1` is the first argument — `/fix-issue 482` makes `$1` = `482`.
- `` !`gh issue view $1` `` runs the GitHub CLI **at invocation time** and injects the issue text directly into the prompt, so Claude starts with full context.
- `allowed-tools` is scoped: only `gh issue view` is permitted from Bash (not arbitrary shell), plus the file tools needed to make the change.
- The explicit *"Do not commit or push"* keeps the command from taking irreversible actions.

## 3. Use it

```
> /fix-issue 482
```

Claude fetches issue #482, finds the cause, implements a minimal fix, adds a test, and reports back — all from one command.

## 4. A simpler variant (no arguments)

`.claude/commands/review.md`

```markdown
---
description: Review my current uncommitted changes
allowed-tools: Bash(git diff:*), Read, Grep
---

Review these changes for bugs and risky edits, grouped by severity:

!`git diff`
```

Invoke with `/review` — no arguments needed.

## 5. Verify

```
/help          # confirm /fix-issue and /review are listed with their descriptions
/review        # run it on a small change and check the output
```

➡️ Back to [best practices](best-practices.md) · See it combined in the [reference setup](../../implementation/).
