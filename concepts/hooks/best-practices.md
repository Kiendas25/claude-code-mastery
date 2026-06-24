# 🪝 Hooks — Best Practices

> Shell commands Claude Code runs **automatically** at lifecycle events. Hooks turn "please remember to lint" into a guarantee — the harness runs them, not the model.

Configure hooks in `settings.json`:
- **Personal:** `~/.claude/settings.json`
- **Project (shared):** `.claude/settings.json`
- **Local (gitignored):** `.claude/settings.local.json`

## The events

| Event | Fires when… | Common use |
|---|---|---|
| `PreToolUse` | Before a tool runs | Block/guard risky actions, gate permissions |
| `PostToolUse` | After a tool succeeds | Auto-format, lint, run tests on changed files |
| `UserPromptSubmit` | You submit a prompt | Inject extra context, validate input |
| `Stop` | The main agent finishes | Notify, run a final check |
| `SubagentStop` | A subagent finishes | Aggregate/validate subagent output |
| `SessionStart` / `SessionEnd` | Session opens/closes | Load context, clean up |
| `Notification` | Claude sends a notification | Desktop/Slack alerts |
| `PreCompact` | Before context compaction | Persist state |

## Shape of a hook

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
    ]
  }
}
```

- **`matcher`** is a regex against the tool name (used by `PreToolUse`/`PostToolUse`). Empty or `*` matches everything.
- The command receives a **JSON payload on stdin** (e.g. `tool_name`, `tool_input.file_path`, `tool_input.command`).
- **Exit code 0** = success. **Exit code 2** = *block* and feed `stderr` back to Claude. Other non-zero = non-blocking error.
- For richer control, print JSON to stdout (e.g. a `PreToolUse` `permissionDecision` of `allow`/`deny`/`ask`, or `UserPromptSubmit` `additionalContext`). See the [hooks docs](https://docs.claude.com/en/docs/claude-code/hooks).
- `$CLAUDE_PROJECT_DIR` points at the project root — use it for stable script paths.

## Do / Don't

| ✅ Do | ❌ Don't |
|---|---|
| Keep hooks **fast** — they block the loop | Run a 2-minute suite on every keystroke |
| Scope with `matcher` (`Edit|Write`) | Fire on every tool when you mean "on edit" |
| Use **exit code 2** to enforce policy | Print a warning and let the action through |
| Quote paths; handle spaces | Assume `$file` has no spaces |
| Make them **idempotent and safe** | Run destructive commands from a hook |
| Read input from **stdin JSON** | Guess which file changed |

## Security (read this)

Hooks run **arbitrary commands with your full permissions**, automatically. Treat `settings.json` like code:
- Review any hook you didn't write before enabling it.
- Never echo secrets; never `curl | sh` from a hook.
- Keep machine-specific/sensitive hooks in `settings.local.json` (gitignored).

## Common pitfalls

- **Slow hooks** stall every action — offload heavy work or narrow the matcher.
- **`Stop` hooks that create more work** can loop. Add a guard.
- **Forgetting stdin** — most useful hooks parse the JSON payload (e.g. `jq -r '.tool_input.file_path'`).
- **Shell assumptions** — on Windows, ensure `jq`/`bash` exist or write the hook in a portable way.

➡️ See the [worked example](example.md).
