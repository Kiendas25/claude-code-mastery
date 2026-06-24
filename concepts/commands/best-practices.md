# ⌨️ Slash Commands — Best Practices

> Reusable prompts you invoke with `/name`. Anything you type to Claude more than twice is a candidate for a slash command.

Commands live in:
- **Project (shared with your team):** `.claude/commands/*.md`
- **Personal (all your projects):** `~/.claude/commands/*.md`

The **filename is the command name**: `.claude/commands/review.md` → `/review`.

```markdown
---
description: Review the current diff and summarize risks
argument-hint: [path]
allowed-tools: Bash(git diff:*), Read, Grep
model: sonnet
---

Review the changes in $ARGUMENTS for bugs and risky edits.
Current diff:
!`git diff`
```

## Frontmatter fields

| Field | Purpose |
|---|---|
| `description` | Shown in `/help`; helps you (and Claude) pick the command |
| `argument-hint` | Autocomplete hint, e.g. `[issue-number]` or `[file] [message]` |
| `allowed-tools` | Tools the command may use (required for `!` bash execution) |
| `model` | Pin a specific model for this command |
| `disable-model-invocation` | Prevent Claude from auto-running it (user-only) |

## Dynamic features

| Syntax | Does |
|---|---|
| `$ARGUMENTS` | All arguments as one string |
| `$1`, `$2`, … | Positional arguments |
| `` !`command` `` | Runs the shell command **and injects its output** (needs `allowed-tools: Bash(...)`) |
| `@path/to/file` | Inlines a file's contents into the prompt |

## Do / Don't

| ✅ Do | ❌ Don't |
|---|---|
| Keep one command = one job | Build a Swiss-army command with branching modes |
| Add an `argument-hint` so usage is obvious | Leave users guessing what to pass |
| Scope `allowed-tools` tightly (e.g. `Bash(git diff:*)`) | Grant blanket `Bash` when you only need `git diff` |
| Use subfolders to group (`commands/git/…`) | Dump 40 commands in one flat list |
| Commit project commands so the team shares them | Keep team-critical commands only in your personal dir |

## Organizing with namespaces

Group related commands in subdirectories: `.claude/commands/git/sync.md`. The folder appears as a **namespace label** in `/help` (e.g. `(project:git)`) to keep long lists readable. The command is still invoked by its filename.

## Common pitfalls

- **Forgetting `$ARGUMENTS`/`$1`.** Without them the command ignores what the user typed.
- **`!` without `allowed-tools: Bash`.** The shell injection silently won't run.
- **Hardcoding secrets** in a committed project command. Never. Use env or MCP instead.
- **Over-broad `allowed-tools`.** A command can do anything its tools allow — scope them.

## Commands vs. skills vs. agents

- **Command** = a prompt *you* trigger on demand (`/review`).
- **Skill** = knowledge Claude pulls in *automatically* when relevant ([skills](../skills/best-practices.md)).
- **Agent** = a separate context that *executes* a delegated task ([agents](../agents/best-practices.md)).

➡️ See the [worked example](example.md).
