# ⚙️ Settings & Permissions — Worked Example

A practical, **team-shared** `.claude/settings.json` that cuts prompt fatigue while staying safe — plus a personal override file.

## 1. Project settings — `.claude/settings.json` (commit this)

```json
{
  "permissions": {
    "allow": [
      "Bash(npm run test:*)",
      "Bash(npm run lint:*)",
      "Bash(npm run build)",
      "Bash(git status)",
      "Bash(git diff:*)",
      "Read(./**)"
    ],
    "ask": [
      "Bash(git push:*)",
      "WebFetch"
    ],
    "deny": [
      "Read(./.env)",
      "Read(./.env.*)",
      "Read(./secrets/**)",
      "Bash(rm -rf:*)",
      "Bash(git push --force:*)"
    ],
    "defaultMode": "default"
  },
  "env": {
    "NODE_ENV": "development"
  },
  "includeCoAuthoredBy": true
}
```

What this buys you:
- **No more prompts** for running tests, lint, build, or `git diff` — the stuff you approve a hundred times a day.
- **Always asks** before pushing or fetching the web.
- **Never** reads secrets or runs `rm -rf` / force-push — even if asked, `deny` wins.

## 2. Personal override — `.claude/settings.local.json` (gitignored)

```json
{
  "permissions": {
    "allow": [
      "Bash(docker compose up:*)"
    ]
  },
  "model": "claude-sonnet-4-6"
}
```

This is *your* machine's tweak (you use Docker locally; teammates may not). Because `.gitignore` excludes `settings.local.json`, it never lands in the shared repo.

## 3. Manage interactively

```
/permissions      # view and edit allow / ask / deny rules in-session
```

When Claude asks for a new permission, you can choose "always allow" and it's written to your settings automatically.

## 4. Verify

```
> run the tests            # should run with NO permission prompt
> read .env                # should be DENIED
> push to origin           # should ASK first
```

If a routine command still prompts every time, add a narrow `allow` rule for it — **don't** reach for `bypassPermissions`.

➡️ Back to [best practices](best-practices.md) · See this wired together in the [reference setup](../../implementation/).
