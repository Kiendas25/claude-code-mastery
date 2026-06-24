# 🛠️ Implementation Details — Reference `.claude/` Setup

A **complete, copy-pasteable** project configuration that combines every core concept into one working setup. Use it as the starting point for any serious project.

## What's inside

```
reference-claude-setup/
├── CLAUDE.md                         ← project memory (commands, conventions, gotchas)
├── .mcp.json                         ← team MCP servers (secrets via ${ENV})
└── .claude/
    ├── settings.json                 ← permissions + hooks wiring
    ├── agents/
    │   └── code-reviewer.md          ← read-only review subagent
    ├── commands/
    │   └── fix-issue.md              ← /fix-issue [n] workflow command
    ├── hooks/
    │   ├── format.sh                 ← auto-format edited files (PostToolUse)
    │   └── guard.sh                  ← block secrets & destructive shell (PreToolUse)
    └── skills/
        └── changelog-writer/
            └── SKILL.md              ← on-demand changelog skill
```

## Each file maps to a concept

| File | Concept | Guide |
|---|---|---|
| `CLAUDE.md` | Memory | [memory](../concepts/memory/best-practices.md) |
| `.mcp.json` | MCP servers | [mcp](../concepts/mcp/best-practices.md) |
| `.claude/settings.json` | Settings & permissions + hooks | [settings](../concepts/settings-permissions/best-practices.md) · [hooks](../concepts/hooks/best-practices.md) |
| `.claude/agents/code-reviewer.md` | Agents | [agents](../concepts/agents/best-practices.md) |
| `.claude/commands/fix-issue.md` | Slash commands | [commands](../concepts/commands/best-practices.md) |
| `.claude/hooks/*.sh` | Hooks | [hooks](../concepts/hooks/best-practices.md) |
| `.claude/skills/changelog-writer/SKILL.md` | Skills | [skills](../concepts/skills/best-practices.md) |

## How to use it

1. Copy the pieces you want into your project root:
   ```bash
   cp -r reference-claude-setup/.claude   /path/to/your/project/
   cp    reference-claude-setup/CLAUDE.md /path/to/your/project/
   cp    reference-claude-setup/.mcp.json /path/to/your/project/
   ```
2. Make the hooks executable:
   ```bash
   chmod +x /path/to/your/project/.claude/hooks/*.sh
   ```
3. **Adapt** `CLAUDE.md` (your commands/conventions), `settings.json` (your allow/deny rules), and `.mcp.json` (your servers). Replace placeholders.
4. Open the project with `claude`, run `/agents`, `/skills`, `/permissions`, `/hooks` to confirm everything is detected.

## Try the guided build

Tutorial 03 builds this setup step by step with explanations:
➡️ [Building an Agentic Workflow](../tutorials/03-building-an-agentic-workflow.md)
