# Tutorial 03 · Building an Agentic Workflow

Goal: wire several primitives together into a repeatable pipeline, then run the full **Explore → Plan → Implement → Verify** loop through it. By the end you'll have a `.claude/` setup that enforces quality automatically.

> This mirrors the complete [reference setup](../implementation/) — build it here step by step.

## What we're building

- A **`/fix-issue` command** to start work from a ticket
- A **format hook** so every edit is auto-formatted
- A **guard hook** that blocks edits to secrets
- A **code-reviewer agent** as the quality gate
- Sensible **permissions** so routine actions don't prompt

## 1. The command

`.claude/commands/fix-issue.md`:

```markdown
---
description: Fetch a GitHub issue, plan a fix, and implement it
argument-hint: [issue-number]
allowed-tools: Bash(gh issue view:*), Read, Grep, Glob, Edit, Write
model: sonnet
---

We are fixing GitHub issue #$1.

## Issue
!`gh issue view $1`

## Task
1. Restate the issue and expected behavior in one sentence.
2. Find the relevant code and explain the root cause.
3. Implement the smallest fix; add a test that fails without it.
4. Report what changed and how to verify. Do not commit or push.
```

## 2. The hooks

`.claude/settings.json`:

```json
{
  "hooks": {
    "PostToolUse": [
      { "matcher": "Edit|Write|MultiEdit",
        "hooks": [{ "type": "command", "command": "$CLAUDE_PROJECT_DIR/.claude/hooks/format.sh", "timeout": 30 }] }
    ],
    "PreToolUse": [
      { "matcher": "Bash|Edit|Write|MultiEdit",
        "hooks": [{ "type": "command", "command": "$CLAUDE_PROJECT_DIR/.claude/hooks/guard.sh" }] }
    ]
  },
  "permissions": {
    "allow": ["Bash(npm run test:*)", "Bash(git diff:*)", "Read(./**)"],
    "ask": ["Bash(git push:*)"],
    "deny": ["Read(./.env)", "Read(./secrets/**)", "Bash(rm -rf:*)"],
    "defaultMode": "default"
  }
}
```

Grab the two hook scripts (`format.sh`, `guard.sh`) from the [hooks example](../concepts/hooks/example.md) and `chmod +x .claude/hooks/*.sh`.

## 3. The review agent

Reuse the `code-reviewer` from [Tutorial 02](02-your-first-custom-agent.md) (`.claude/agents/code-reviewer.md`).

## 4. Run the full loop

Now drive a real task through the pipeline:

```
# 1) EXPLORE — read-only, in a subagent
> Use a subagent to summarize how config loading works. Don't edit anything.

# 2) PLAN — Shift+Tab into plan mode
> /fix-issue 142
  (Claude pulls the issue, then proposes a plan. Review and refine it.)

# 3) IMPLEMENT — approve the plan
  (Claude edits; the format hook cleans each file; the guard blocks anything risky.)

# 4) VERIFY — gate "done"
> run the tests and show the output
> use the code-reviewer agent on my changes
> commit with a clear message. do not push.
```

## 5. What just happened

| Stage | Primitive | Guarantee |
|---|---|---|
| Start from ticket | Command | Consistent, context-rich kickoff |
| Edits | PostToolUse hook | Always formatted |
| Safety | PreToolUse hook + deny rules | Secrets and `rm -rf` can't slip through |
| Plan | Plan mode | Approve the approach before edits |
| Quality | Reviewer agent + tests | "Done" = tested **and** reviewed |

You've turned a pile of features into a **system**. Commit `.claude/` and your whole team inherits the same guardrails.

## Next steps

- Add an [MCP server](../concepts/mcp/example.md) (e.g. your issue tracker) so `/fix-issue` can pull tickets without the CLI.
- Package a recurring technique as a [skill](../concepts/skills/example.md).
- Explore the complete [reference setup](../implementation/) and adapt it.

➡️ Back to [all tutorials](README.md) · [Workflows best practices](../concepts/workflows/best-practices.md).
