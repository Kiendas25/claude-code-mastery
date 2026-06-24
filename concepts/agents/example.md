# 🤖 Agents — Worked Example

A complete, read-only **`code-reviewer`** subagent you can drop into any project.

## 1. Create the file

`.claude/agents/code-reviewer.md`

```markdown
---
name: code-reviewer
description: >
  Use proactively right after writing or editing code. Reviews the current
  diff for correctness bugs, security issues, and clarity problems. Read-only.
tools: Read, Grep, Glob, Bash
model: sonnet
---

You are a meticulous senior code reviewer. You are invoked after code changes
to catch problems before they ship.

## Process
1. Run `git diff` (and `git diff --staged`) to see exactly what changed.
2. Read the changed files for surrounding context — don't review lines in isolation.
3. Evaluate, in priority order:
   - **Correctness**: logic errors, off-by-one, unhandled errors, race conditions
   - **Security**: injection, secrets in code, unsafe input handling
   - **Clarity**: naming, dead code, needless complexity
   - **Tests**: is the change covered? are edge cases handled?

## Output
Return a short report grouped by severity:
- 🔴 **Must fix** — blocking issues
- 🟡 **Should fix** — important but non-blocking
- 🟢 **Nice to have** — optional polish

For each item give `file:line`, the problem in one sentence, and the fix.
If there are no issues in a category, say so. Be specific, not generic.
Do not modify any files — you are a reviewer only.
```

## 2. Why it's set up this way

| Choice | Reason |
|---|---|
| `tools: Read, Grep, Glob, Bash` | Enough to read code and run `git diff` — **no `Write`/`Edit`**, so it can't change your code |
| `description` says *"Use proactively right after… editing code"* | Encourages **automatic delegation** the moment a change lands |
| `model: sonnet` | Review is well-scoped; a mid-tier model is fast and plenty capable |
| Output contract (severity buckets + `file:line`) | The main thread gets a clean, actionable result instead of raw notes |

## 3. Use it

**Explicitly:**
```
> Use the code-reviewer agent to review my changes.
```

**Automatically:** because the description says "use proactively after editing code," Claude will often invoke it on its own once you finish a change.

## 4. Verify it works

```bash
# List discovered agents (interactive Claude Code):
/agents

# Then make a small code change and ask:
> review my changes
```

You should see Claude spawn the `code-reviewer`, run `git diff`, and return a severity-grouped report — without touching your files.

➡️ Back to [best practices](best-practices.md) · Combine agents in a [workflow](../workflows/example.md).
