# 🧠 Memory & CLAUDE.md — Best Practices

> `CLAUDE.md` is the context Claude reads **every session**. It's how you stop re-explaining your project. Because it loads every time, it's also a token budget — keep it high-signal.

## The memory hierarchy

Loaded together, most-specific wins:

| Level | File | Scope |
|---|---|---|
| **Enterprise** | managed policy file | Org-wide, set by admins |
| **Project** | `./CLAUDE.md` | This repo — **commit it**, shared with the team |
| **User** | `~/.claude/CLAUDE.md` | You, across all projects |

Subdirectory `CLAUDE.md` files are picked up when you work in that part of the tree — handy for monorepos.

## Managing memory

| Action | How |
|---|---|
| Bootstrap a project file | `/init` (scans the repo and drafts `CLAUDE.md`) |
| Quick-add a memory | Start a prompt line with `#` — Claude appends it to a memory file |
| Edit memory files | `/memory` |
| Pull in other files | `@path/to/file` import inside `CLAUDE.md` |

## What belongs in CLAUDE.md

Document what's **not obvious from the code**:

- **Commands**: how to build, test, lint, run (`npm test`, `make dev`, …)
- **Conventions**: style rules, patterns, "we use X not Y"
- **Architecture**: the 5-line mental model + pointers to deeper docs
- **Gotchas**: the footguns that trip everyone up
- **Do-nots**: "never edit generated files in `dist/`"

## Do / Don't

| ✅ Do | ❌ Don't |
|---|---|
| Keep it **concise and skimmable** (bullets) | Paste the whole README/wiki |
| Document the **non-obvious** | Restate what the code already shows |
| Use **imports** (`@docs/architecture.md`) to avoid duplication | Copy-paste docs that will drift |
| Put personal prefs in **user** memory | Force your keybindings on the team's project file |
| **Prune** stale entries regularly | Let it grow into a 600-line archive |
| Keep secrets **out** | Store tokens/paths-to-secrets in memory |

## Imports

```markdown
See @docs/architecture.md for the system overview.
Personal shortcuts: @~/.claude/my-conventions.md
```

Imports are resolved recursively (to a sensible depth), so you can compose memory from focused files instead of one giant document.

## Common pitfalls

- **Bloat.** Every token in `CLAUDE.md` is paid every turn. Ruthlessly trim.
- **Staleness.** Wrong instructions are worse than none — review when things change.
- **Transient notes.** Task-specific scratch doesn't belong here; use the conversation or a plan.
- **Secrets.** Never. Use env vars / MCP / settings instead.

➡️ See the [worked example](example.md).
