#!/usr/bin/env bash
# PostToolUse hook: auto-format the file Claude just edited.
# Receives the tool-call JSON payload on stdin.
set -euo pipefail

file="$(jq -r '.tool_input.file_path // empty')"
[ -z "$file" ] && exit 0          # nothing to format
[ -f "$file" ] || exit 0

case "$file" in
  *.js|*.ts|*.jsx|*.tsx|*.json|*.css|*.md)
    npx --no-install prettier --write "$file" 2>/dev/null || true ;;
  *.py)
    ruff format "$file" 2>/dev/null || black "$file" 2>/dev/null || true ;;
  *.go)
    gofmt -w "$file" 2>/dev/null || true ;;
esac
exit 0
