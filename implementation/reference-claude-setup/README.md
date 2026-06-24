# Reference `.claude/` Setup

A working example project configuration. Copy these files into a real project, adapt the placeholders, and you have a setup that:

- Starts work from a ticket (`/fix-issue`)
- Auto-formats every edit and blocks edits to secrets / destructive shell
- Reviews changes with a read-only agent
- Knows your project via `CLAUDE.md`
- Connects team tools via MCP
- Cuts permission prompts without sacrificing safety

See [`../README.md`](../README.md) for the file-by-file concept map, or build it step by step in [Tutorial 03](../../tutorials/03-building-an-agentic-workflow.md).

## Quick install

```bash
cp -r reference-claude-setup/.claude   /path/to/project/
cp    reference-claude-setup/CLAUDE.md /path/to/project/
cp    reference-claude-setup/.mcp.json /path/to/project/
chmod +x /path/to/project/.claude/hooks/*.sh
```

Then adapt `CLAUDE.md`, `.claude/settings.json`, and `.mcp.json` to your project before relying on them.
