# Tutorial 02 · Your First Custom Agent

Goal: build a `code-reviewer` [subagent](../concepts/agents/best-practices.md), verify Claude discovers it, and use it on real changes.

## 1. Create the agents directory

```bash
mkdir -p .claude/agents
```

## 2. Write the agent

Create `.claude/agents/code-reviewer.md`:

```markdown
---
name: code-reviewer
description: >
  Use proactively right after writing or editing code. Reviews the current
  diff for correctness bugs, security issues, and clarity problems. Read-only.
tools: Read, Grep, Glob, Bash
model: sonnet
---

You are a meticulous senior code reviewer invoked after code changes.

## Process
1. Run `git diff` and `git diff --staged` to see what changed.
2. Read the changed files for surrounding context.
3. Evaluate in priority order: correctness → security → clarity → test coverage.

## Output
Group findings by severity (🔴 must fix, 🟡 should fix, 🟢 nice to have).
For each: `file:line`, the problem in one sentence, and the fix.
Do not modify any files — you review only.
```

Two things make this work: `tools` excludes `Write`/`Edit` (so it *can't* change code), and the `description` says *"use proactively after editing"* (so Claude delegates to it automatically).

## 3. Verify Claude found it

```
/agents
```

You should see `code-reviewer` listed with its description.

## 4. Use it

Make a small change, then:

```
> review my changes
```

Claude spins up the subagent, runs `git diff`, and returns a severity-grouped report — in its **own** context window, so your main thread stays clean.

## 5. Add a second agent

Create `.claude/agents/test-runner.md`:

```markdown
---
name: test-runner
description: Use to run the test suite and diagnose failures after code changes
tools: Bash, Read, Grep
model: sonnet
---

Run the project's tests (check CLAUDE.md / package.json for the command).
If tests fail, identify the root cause and propose the minimal fix.
Report a concise pass/fail summary with failure details.
```

Now you have a review-and-test pair you can invoke together:

```
> run the test-runner, then the code-reviewer on my changes
```

## 6. Make agents reusable across projects

Move an agent to `~/.claude/agents/` and it's available everywhere — great for personal-favorite agents like `code-reviewer`.

## What you learned

- Agents are Markdown + frontmatter in `.claude/agents/`.
- `tools` enforces least privilege; `description` drives auto-delegation.
- Subagents run isolated and return a result — ideal for review, testing, and exploration.

➡️ Next: [Tutorial 03 · Building an Agentic Workflow](03-building-an-agentic-workflow.md) · Deeper: [Agents best practices](../concepts/agents/best-practices.md).
