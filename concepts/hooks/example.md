# 🪝 Hooks — Worked Example

Two hooks that together enforce real discipline:

1. **Auto-format** every file Claude edits (`PostToolUse`).
2. **Block edits to secrets** and dangerous shell (`PreToolUse`, exit code 2).

## 1. Configure `settings.json`

`.claude/settings.json`

```json
{
  "hooks": {
    "PostToolUse": [
      {
        "matcher": "Edit|Write|MultiEdit",
        "hooks": [
          { "type": "command", "command": "$CLAUDE_PROJECT_DIR/.claude/hooks/format.sh", "timeout": 30 }
        ]
      }
    ],
    "PreToolUse": [
      {
        "matcher": "Bash|Edit|Write|MultiEdit",
        "hooks": [
          { "type": "command", "command": "$CLAUDE_PROJECT_DIR/.claude/hooks/guard.sh" }
        ]
      }
    ]
  }
}
```

## 2. The formatter hook

`.claude/hooks/format.sh`

```bash
#!/usr/bin/env bash
# Reads the PostToolUse JSON payload from stdin and formats the changed file.
set -euo pipefail

file="$(jq -r '.tool_input.file_path // empty')"
[ -z "$file" ] && exit 0          # nothing to format
[ -f "$file" ] || exit 0

case "$file" in
  *.js|*.ts|*.jsx|*.tsx|*.json|*.css|*.md) npx --no-install prettier --write "$file" 2>/dev/null || true ;;
  *.py)  ruff format "$file" 2>/dev/null || black "$file" 2>/dev/null || true ;;
esac
exit 0
```

## 3. The guard hook (blocks with exit code 2)

`.claude/hooks/guard.sh`

```bash
#!/usr/bin/env bash
# Blocks edits to secret files and obviously destructive shell commands.
set -euo pipefail
payload="$(cat)"

file="$(printf '%s' "$payload" | jq -r '.tool_input.file_path // empty')"
cmd="$(printf '%s' "$payload"  | jq -r '.tool_input.command   // empty')"

# 1) Protect secret files from edits
if printf '%s' "$file" | grep -Eq '(^|/)\.env|\.pem$|secrets?\.'; then
  echo "Refusing to modify a secrets file: $file" >&2
  exit 2          # exit 2 = block the tool, show this message to Claude
fi

# 2) Block destructive shell
if printf '%s' "$cmd" | grep -Eq 'rm[[:space:]]+-rf[[:space:]]+/|git[[:space:]]+push.*--force'; then
  echo "Blocked a destructive command. Ask the human to run it manually." >&2
  exit 2
fi

exit 0           # allow everything else
```

Make them executable: `chmod +x .claude/hooks/*.sh`

## 4. What happens now

- Claude edits `app.ts` → `format.sh` runs Prettier automatically. No more "please format."
- Claude tries to edit `.env` → `guard.sh` exits `2`, the edit is **blocked**, and Claude is told *why*, so it adapts.
- Claude tries `rm -rf /` or a force-push → blocked before it runs.

## 5. Verify

```
# In Claude Code:
/hooks                         # inspect configured hooks
> create a file test.ts with a messy const   # should come back formatted
> add a line to .env                          # should be refused
```

> 💡 On Windows, ensure `jq` and a bash shell are available, or port these to PowerShell. The JSON payload shape is the same.

➡️ Back to [best practices](best-practices.md) · See hooks in the full [reference setup](../../implementation/).
