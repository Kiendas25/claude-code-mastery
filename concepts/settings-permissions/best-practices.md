# ⚙️ Settings & Permissions — Best Practices

> `settings.json` configures how Claude Code behaves; **permissions** control what it's allowed to do without asking. Tuned well, you get fewer interruptions *and* tighter safety.

## Where settings live (precedence, highest first)

1. **Enterprise managed** policy (set by admins) — wins over everything
2. **Command-line** flags
3. **`.claude/settings.local.json`** — your personal project overrides (gitignored)
4. **`.claude/settings.json`** — project settings (committed, team-shared)
5. **`~/.claude/settings.json`** — your user settings (all projects)

## Permission rules

`permissions` has three lists — `allow`, `ask`, `deny` — of `Tool(specifier)` rules. **`deny` always wins.**

```json
{
  "permissions": {
    "allow": [
      "Bash(npm run test:*)",
      "Bash(git diff:*)",
      "Read(./src/**)"
    ],
    "ask": [
      "Bash(git push:*)"
    ],
    "deny": [
      "Read(./.env)",
      "Read(./secrets/**)",
      "Bash(rm -rf:*)"
    ],
    "defaultMode": "default"
  }
}
```

Rule syntax: exact (`Bash(npm run lint)`), prefix wildcard (`Bash(npm run test:*)`), paths (`Read(./src/**)`, `Edit(./docs/**)`), domains (`WebFetch(domain:example.com)`), MCP tools (`mcp__server__tool`).

## Permission modes (`defaultMode`)

| Mode | Behavior |
|---|---|
| `default` | Prompt for permission the first time each action type is used |
| `acceptEdits` | Auto-accept file edits (still prompts for riskier actions) |
| `plan` | Read-only [plan mode](../plan-mode/best-practices.md) |
| `bypassPermissions` | Skip all prompts — **dangerous**, use only in trusted/sandboxed contexts |

## Do / Don't

| ✅ Do | ❌ Don't |
|---|---|
| **`deny`** secret files and destructive commands | Rely on remembering not to read `.env` |
| `allow` safe, repetitive read-only commands to cut prompt fatigue | `allow` blanket `Bash(*)` |
| Commit team rules in **`.claude/settings.json`** | Put machine-specific paths in the shared file |
| Keep personal overrides in **`settings.local.json`** | Commit your local overrides (or secrets) |
| Scope rules **narrowly** (`Bash(npm run test:*)`) | Grant whole-tool access "to be safe" |
| Reach for **`bypassPermissions`** only in sandboxes | Make it your everyday default |

## Reducing prompt fatigue (the right way)

Don't fix prompts by going `bypassPermissions`. Instead, **allowlist the specific safe actions** you do constantly (your test command, `git diff`, reading source) and keep prompts for everything else. Use `/permissions` to review and edit rules interactively.

## Other useful settings

`model`, `env` (environment variables for the session), `hooks` ([hooks](../hooks/best-practices.md)), `outputStyle`, `includeCoAuthoredBy`, `cleanupPeriodDays`, and status line config all live in `settings.json` too.

## Common pitfalls

- **`Bash(*)` or `bypassPermissions` as a default** — you've removed the safety net.
- **Secrets readable** — always `deny` `.env`, key files, `secrets/**`.
- **Confusing precedence** — local overrides project overrides user; enterprise tops all.
- **Committing `settings.local.json`** — it's meant to be gitignored.

➡️ See the [worked example](example.md).
