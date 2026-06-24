<div align="center">

# 🧠 Claude Code Mastery

### The complete, community-driven guide to **agentic engineering** with Claude Code

*Best practices, concrete examples, tutorials, and battle-tested reference setups — for everyone serious about getting the most out of [Claude Code](https://docs.claude.com/en/docs/claude-code).*

[![Made for Claude Code](https://img.shields.io/badge/Made_for-Claude_Code-D97757?style=for-the-badge&logo=anthropic&logoColor=white)](https://docs.claude.com/en/docs/claude-code)
[![License: MIT](https://img.shields.io/badge/License-MIT-22c55e?style=for-the-badge)](LICENSE)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-3b82f6?style=for-the-badge)](CONTRIBUTING.md)
[![Concepts](https://img.shields.io/badge/Core_Concepts-9-8b5cf6?style=for-the-badge)](#-the-core-concepts)
[![Installable Skill](https://img.shields.io/badge/Installable-Skill-f59e0b?style=for-the-badge)](#-use-it-as-a-skill)

<!-- These light up once the repo is pushed to GitHub. Replace `your-username` everywhere. -->
[![GitHub stars](https://img.shields.io/github/stars/your-username/claude-code-mastery?style=for-the-badge&color=eab308)](https://github.com/your-username/claude-code-mastery/stargazers)
[![Last commit](https://img.shields.io/github/last-commit/your-username/claude-code-mastery?style=for-the-badge)](https://github.com/your-username/claude-code-mastery/commits)

</div>

---

## What is this?

**Claude Code Mastery** is a curated knowledge base for going from *"I run Claude in my terminal"* to *"I orchestrate agents that ship real work."*

It is two things at once:

- 📖 **A resource hub for humans** — the page you're reading, with a clear table linking every core concept to a *best-practices* guide and a *concrete example*.
- 🧩 **An installable Claude Code skill** — drop it into `~/.claude/skills/` and Claude itself can pull up these best practices on demand while you work. (See [Use it as a skill](#-use-it-as-a-skill).)

Everything here is grounded in the [official Claude Code documentation](https://docs.claude.com/en/docs/claude-code) and real-world usage — not hand-waving.

---

## 🧭 The agentic engineering mindset

Mastering Claude Code is less about memorizing flags and more about a shift in how you work. A few principles thread through every guide in this repo:

| Principle | What it means in practice |
|---|---|
| **Context is the product** | The quality of Claude's output tracks the quality of the context you give it. `CLAUDE.md`, the right files, and a sharp prompt beat a clever one-liner. |
| **Delegate, don't micromanage** | Spin focused work out to **subagents** so your main thread stays clean and on-task. |
| **Plan before you patch** | Use **plan mode** to research read-only and agree on an approach *before* code changes. |
| **Verify, then trust** | Wire **hooks** and review **workflows** so "done" means *tested and checked*, not *asserted*. |
| **Automate the repeatable** | Anything you type twice becomes a **slash command**, a **skill**, or a **hook**. |

> 💡 This collection is inspired by the way practitioners like **Boris Cherny** and the Anthropic team talk about Claude Code: a sharp, composable, Unix-y primitive that rewards giving it good context and letting it run in tight loops. See [Acknowledgements](#-acknowledgements).

---

## 🚀 Use it as a skill

Install once and Claude Code can reference these guides while you work.

**Personal (all your projects):**
```bash
git clone https://github.com/your-username/claude-code-mastery.git ~/.claude/skills/claude-code-mastery
```

**Project-scoped (this repo only):**
```bash
git clone https://github.com/your-username/claude-code-mastery.git .claude/skills/claude-code-mastery
```

Claude auto-discovers any `SKILL.md` under those directories. Ask something like *"What are the best practices for Claude Code hooks?"* and it will load the relevant guide. See [`SKILL.md`](SKILL.md) for the entry point.

---

## 📚 The core concepts

The heart of this repo. Each concept links to a **best-practices** guide and a **copy-pasteable example**.

| # | Concept | What it is | 📘 Best Practices | 🧪 Example |
|:-:|---|---|:-:|:-:|
| 1 | 🤖 **Agents (Subagents)** | Delegate focused tasks to specialized agents with their own context window | [Guide](concepts/agents/best-practices.md) | [Example](concepts/agents/example.md) |
| 2 | ⌨️ **Slash Commands** | Turn repeatable prompts into reusable `/commands` | [Guide](concepts/commands/best-practices.md) | [Example](concepts/commands/example.md) |
| 3 | 🧩 **Skills** | Package expertise Claude loads on demand via `SKILL.md` | [Guide](concepts/skills/best-practices.md) | [Example](concepts/skills/example.md) |
| 4 | 🪝 **Hooks** | Run your own scripts on Claude Code lifecycle events | [Guide](concepts/hooks/best-practices.md) | [Example](concepts/hooks/example.md) |
| 5 | 🔄 **Workflows** | Orchestration patterns: TDD, plan-first, parallel agents, review loops | [Guide](concepts/workflows/best-practices.md) | [Example](concepts/workflows/example.md) |
| 6 | 🔌 **MCP Servers** | Connect Claude to external tools, data, and APIs | [Guide](concepts/mcp/best-practices.md) | [Example](concepts/mcp/example.md) |
| 7 | 🧠 **Memory & CLAUDE.md** | Give Claude durable project and personal context | [Guide](concepts/memory/best-practices.md) | [Example](concepts/memory/example.md) |
| 8 | 🗺️ **Plan Mode** | Research safely and approve a plan before any edits | [Guide](concepts/plan-mode/best-practices.md) | [Example](concepts/plan-mode/example.md) |
| 9 | ⚙️ **Settings & Permissions** | Configure behavior and control what Claude may do | [Guide](concepts/settings-permissions/best-practices.md) | [Example](concepts/settings-permissions/example.md) |

---

## 🎓 Tutorials

Step-by-step, start-to-finish walkthroughs in [`tutorials/`](tutorials/):

- [01 · Getting Started](tutorials/01-getting-started.md) — install, first session, the loop that matters
- [02 · Your First Custom Agent](tutorials/02-your-first-custom-agent.md) — build and use a subagent end-to-end
- [03 · Building an Agentic Workflow](tutorials/03-building-an-agentic-workflow.md) — combine commands + hooks + agents into a real pipeline

---

## 🎬 Videos & Talks

A curated, contribution-friendly index of the best talks, demos, and channels in [`videos/`](videos/README.md).

---

## 🛠️ Implementation Details

A complete, copy-pasteable [`.claude/` reference setup](implementation/) that combines agents, commands, skills, hooks, MCP, and settings into one working project configuration.

---

## 🤝 Contributing

This is meant to be *the* community resource — PRs are very welcome. Read [CONTRIBUTING.md](CONTRIBUTING.md) for structure conventions, the style guide, and how to propose a new concept page.

---

## 🙏 Acknowledgements

- The **Anthropic** team for Claude Code and its [documentation](https://docs.claude.com/en/docs/claude-code).
- **Boris Cherny** and the broader community whose talks and writing shaped the "agentic engineering" framing used throughout this guide.
- Everyone who [contributes](CONTRIBUTING.md) a guide, example, or correction.

---

## 📄 License

[MIT](LICENSE) © 2026 Lauro Maia. Learn freely, share freely.
