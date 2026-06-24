# Tutorial 01 · Getting Started

Goal: install Claude Code, run your first session, and learn the loop that makes it productive.

## 1. Install

```bash
npm install -g @anthropic-ai/claude-code
```

Verify:

```bash
claude --version
```

> Native installers and other methods exist too — see the [official setup docs](https://docs.claude.com/en/docs/claude-code/setup).

## 2. Authenticate

From inside any project directory, start Claude Code:

```bash
cd my-project
claude
```

The first run walks you through signing in (browser-based for Pro/Max, or an API key). After that you're dropped into the interactive session.

## 3. Orient yourself

A few commands you'll use constantly:

| Command | Does |
|---|---|
| `/help` | List commands and shortcuts |
| `/init` | Scan the repo and draft a [`CLAUDE.md`](../concepts/memory/best-practices.md) |
| `/clear` | Reset the conversation/context (use between tasks) |
| `/agents`, `/skills`, `/mcp`, `/permissions` | Inspect what's configured |
| **Shift+Tab** | Cycle permission modes (normal → auto-accept edits → [plan mode](../concepts/plan-mode/best-practices.md)) |

## 4. Give it context

Run `/init` once so Claude understands your project. Open the generated `CLAUDE.md` and add your build/test commands and any gotchas. This single step dramatically improves every later response. (More: [Memory & CLAUDE.md](../concepts/memory/best-practices.md).)

## 5. The core loop

The reliable rhythm for any task:

1. **Ask it to explore first** — *"Find where X is handled and explain the flow."* (Don't jump to edits.)
2. **Plan** — for anything non-trivial, **Shift+Tab** into plan mode and have it propose an approach.
3. **Implement** — approve, then let it make the change in small steps.
4. **Verify** — *"Run the tests and show me the output."* Don't accept "done" without a check.

Try it now on something tiny:

```
> Add a /health endpoint that returns {"status":"ok"} and a test for it.
  Then run the tests and show me the result.
```

## 6. Keep context clean

When you switch to an unrelated task, run `/clear`. A focused context produces sharper results than a sprawling one. (More: [Workflows](../concepts/workflows/best-practices.md).)

## You're set

You can now run a session, give Claude project context, and drive the explore → plan → implement → verify loop.

➡️ Next: [Tutorial 02 · Your First Custom Agent](02-your-first-custom-agent.md).
