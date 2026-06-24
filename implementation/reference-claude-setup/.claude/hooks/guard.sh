#!/usr/bin/env bash
# PreToolUse hook: block edits to secret files and destructive shell commands.
# Exit code 2 = block the tool and show the message to Claude.
set -euo pipefail
payload="$(cat)"

file="$(printf '%s' "$payload" | jq -r '.tool_input.file_path // empty')"
cmd="$(printf '%s'  "$payload" | jq -r '.tool_input.command   // empty')"

# 1) Protect secret files from edits
if printf '%s' "$file" | grep -Eq '(^|/)\.env|\.pem$|secrets?\.'; then
  echo "Refusing to modify a secrets file: $file" >&2
  exit 2
fi

# 2) Block obviously destructive shell
if printf '%s' "$cmd" | grep -Eq 'rm[[:space:]]+-rf[[:space:]]+/|git[[:space:]]+push.*--force'; then
  echo "Blocked a destructive command. Ask the human to run it manually." >&2
  exit 2
fi

exit 0   # allow everything else
