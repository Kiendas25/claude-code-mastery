# 🔌 MCP Servers — Best Practices

> The **Model Context Protocol** lets Claude Code talk to external systems — databases, issue trackers, browsers, your own internal APIs. An MCP server exposes tools (and resources) that show up to Claude as `mcp__<server>__<tool>`.

## Adding a server

```bash
# stdio (a local command)
claude mcp add filesystem -- npx -y @modelcontextprotocol/server-filesystem ./

# remote (HTTP/SSE)
claude mcp add --transport http sentry https://mcp.example.com/mcp

# manage
claude mcp list
claude mcp remove filesystem
```

In a session, `/mcp` shows connected servers, their tools, and auth status.

## Scopes — where the config lives

| Scope | Stored in | Use for |
|---|---|---|
| **local** (default) | your user config, this project only | Personal experiments, private servers |
| **project** | `.mcp.json` (committed) | Team tools everyone on the repo should have |
| **user** | your user config, all projects | Personal servers you want everywhere |

Pick scope with `-s local|project|user` on `claude mcp add`.

## Transports

- **stdio** — Claude launches a local process and talks over stdin/stdout. Great for local tools.
- **HTTP / SSE** — connect to a remote server (often with OAuth). Great for hosted services.

## Do / Don't

| ✅ Do | ❌ Don't |
|---|---|
| Put team servers in **`.mcp.json`** and commit it | Make teammates re-add servers by hand |
| Reference secrets via **`${ENV_VAR}`** expansion | Hardcode tokens in `.mcp.json` |
| Add only the servers you actually need | Install 12 servers and bloat every prompt |
| **Vet** third-party servers before adding | Trust an unknown server with your data |
| Disable/remove unused servers | Leave dead servers consuming context |

## Security — MCP servers are powerful

An MCP server runs with access you grant and can read data and take actions. Treat adding one like adding a dependency:

- **Only add servers you trust.** A malicious server can exfiltrate data or take harmful actions.
- **Prompt-injection risk:** tool *results* are untrusted input. A web page or ticket fetched via MCP can contain instructions — don't let Claude blindly act on them for sensitive operations.
- **Least privilege:** scope tokens (read-only where possible), and prefer narrow servers over god-mode ones.
- **Secrets:** keep them in env vars, never in committed config.

## Context cost

Every connected server injects its tool definitions into context. More servers = less room for your actual work. Keep the active set lean; remove what you're not using.

## Common pitfalls

- **Secrets committed** in `.mcp.json` — use `${VAR}`.
- **Too many servers** — context bloat and slower, less focused responses.
- **Transport mismatch** — using `stdio` config for a remote server (or vice-versa).
- **Assuming tools are trusted output** — sanitize/confirm before acting on fetched content.

➡️ See the [worked example](example.md).
