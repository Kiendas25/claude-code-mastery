---
name: claude-code-mastery
description: Use when working in Claude Code and you need best practices, patterns, or concrete examples for its power features — subagents/agents, slash commands, skills, hooks, MCP servers, memory and CLAUDE.md, plan mode, settings and permissions, or multi-step agentic workflows.
---

# Claude Code Mastery

## Overview

A reference hub of best practices and concrete examples for getting expert-level results from Claude Code. **Core principle: the quality of Claude's output tracks the quality of the context and structure you give it** — so this skill organizes the durable patterns for each power feature.

## When to use

Load the matching concept file below when you (or the user) are:

- Designing or debugging **subagents**, slash **commands**, **skills**, or **hooks**
- Wiring up **MCP servers** or external tools
- Setting up **memory / CLAUDE.md** or **settings / permissions**
- Deciding *how* to approach a task — **plan mode** and **workflow** patterns (TDD, plan-first, parallel agents, review loops)
- Asking "what's the best-practice / idiomatic way to do X in Claude Code?"

Each concept has a `best-practices.md` (the principles + do/don't) and an `example.md` (a concrete, copy-pasteable setup). Read the best-practices file first; load the example only when implementing.

## Quick reference

| Concept | Best Practices | Example |
|---|---|---|
| Agents (subagents) | [concepts/agents/best-practices.md](concepts/agents/best-practices.md) | [concepts/agents/example.md](concepts/agents/example.md) |
| Slash commands | [concepts/commands/best-practices.md](concepts/commands/best-practices.md) | [concepts/commands/example.md](concepts/commands/example.md) |
| Skills | [concepts/skills/best-practices.md](concepts/skills/best-practices.md) | [concepts/skills/example.md](concepts/skills/example.md) |
| Hooks | [concepts/hooks/best-practices.md](concepts/hooks/best-practices.md) | [concepts/hooks/example.md](concepts/hooks/example.md) |
| Workflows | [concepts/workflows/best-practices.md](concepts/workflows/best-practices.md) | [concepts/workflows/example.md](concepts/workflows/example.md) |
| MCP servers | [concepts/mcp/best-practices.md](concepts/mcp/best-practices.md) | [concepts/mcp/example.md](concepts/mcp/example.md) |
| Memory & CLAUDE.md | [concepts/memory/best-practices.md](concepts/memory/best-practices.md) | [concepts/memory/example.md](concepts/memory/example.md) |
| Plan mode | [concepts/plan-mode/best-practices.md](concepts/plan-mode/best-practices.md) | [concepts/plan-mode/example.md](concepts/plan-mode/example.md) |
| Settings & permissions | [concepts/settings-permissions/best-practices.md](concepts/settings-permissions/best-practices.md) | [concepts/settings-permissions/example.md](concepts/settings-permissions/example.md) |

## Going deeper

- **Tutorials** — end-to-end walkthroughs in [`tutorials/`](tutorials/)
- **Reference setup** — a full working `.claude/` config in [`implementation/`](implementation/)
- **Videos & talks** — curated index in [`videos/`](videos/README.md)

## Core principles (apply everywhere)

1. **Context is the product** — invest in `CLAUDE.md`, the right files, and a precise prompt.
2. **Delegate to subagents** — keep the main thread focused; fan out independent work.
3. **Plan before you patch** — agree on an approach in plan mode before edits.
4. **Verify, then trust** — use hooks and review workflows so "done" means tested and checked.
5. **Automate the repeatable** — promote anything you do twice into a command, skill, or hook.

> Always prefer the official docs as the source of truth: https://docs.claude.com/en/docs/claude-code
