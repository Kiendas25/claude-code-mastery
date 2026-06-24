# 🤖 Agents (Subagents) — Best Practices

> Specialized agents that Claude Code delegates work to. Each runs with its **own context window**, its **own tool permissions**, and a **focused system prompt** — then returns a result to the main thread.

Agents live in:
- **Project:** `.claude/agents/*.md`
- **Personal:** `~/.claude/agents/*.md`

Each file is Markdown with YAML frontmatter; the body is the agent's system prompt.

```markdown
---
name: code-reviewer
description: Use to review a diff for bugs and quality issues after changes are made
tools: Read, Grep, Glob, Bash      # optional — omit to inherit ALL tools
model: sonnet                       # optional — sonnet | opus | haiku | inherit
---

You are a senior code reviewer. Focus on correctness, then clarity...
```

## Why agents matter

- **Context isolation** — heavy exploration happens in the subagent, keeping your main thread lean.
- **Focused expertise** — a tight system prompt outperforms a general one for a specific job.
- **Parallelism** — independent agents can run at the same time (see [workflows](../workflows/best-practices.md)).
- **Least privilege** — give a review agent read-only tools; give a builder write access.

## Do / Don't

| ✅ Do | ❌ Don't |
|---|---|
| Give each agent **one clear responsibility** | Build a do-everything mega-agent |
| Write the `description` for **auto-delegation** (when *should* Claude pick it) | Leave a vague description and wonder why it's never used |
| Restrict `tools` to the minimum needed | Inherit all tools "just in case" for a read-only task |
| Return a **concise, structured result** to the caller | Dump raw logs the main thread must re-parse |
| Name by role: `code-reviewer`, `test-runner` | Use opaque names like `agent2` |
| Choose `model` by job (cheap model for narrow tasks) | Default everything to the biggest model |

## Writing a description that triggers

The `description` is how the main agent decides to delegate. Make it about **when to use**, with concrete triggers:

```yaml
# ✅ triggers reliably
description: Use proactively after writing or editing code to review the diff for bugs, security issues, and style

# ❌ too vague to be picked
description: A helpful code review agent
```

Add words like *"use proactively"* / *"after X"* to encourage automatic use.

## Invoking agents

- **Automatic:** Claude delegates based on the `description` when a task matches.
- **Explicit:** ask for it — *"Use the code-reviewer agent on my changes."*

## Common pitfalls

- **Expecting shared memory.** A subagent only sees the prompt it's handed — *not* your full conversation. Pass the context it needs.
- **Expecting it to ask you questions.** Subagents run autonomously and return once; design the task so it can finish without clarification.
- **Too many overlapping agents.** If two agents' descriptions overlap, delegation gets unpredictable. Keep responsibilities distinct.
- **Over-broad tools.** A reviewer with `Write`/`Bash` can change things you didn't intend. Scope tools deliberately.

## Checklist

- [ ] Single, clear responsibility
- [ ] `description` states *when* to use it (with triggers)
- [ ] `tools` scoped to least privilege
- [ ] `model` appropriate to the task
- [ ] System prompt tells it how to work **and** what to return

➡️ See the [worked example](example.md).
