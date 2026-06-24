# 🔌 MCP Servers — Worked Example

Set up a **project-scoped** `.mcp.json` your whole team shares, with secrets pulled from the environment — never committed.

## 1. Create `.mcp.json` at the repo root

```json
{
  "mcpServers": {
    "filesystem": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-filesystem", "./"],
      "type": "stdio"
    },
    "internal-api": {
      "type": "http",
      "url": "https://mcp.your-company.com/mcp",
      "headers": {
        "Authorization": "Bearer ${INTERNAL_MCP_TOKEN}"
      }
    }
  }
}
```

Key points:
- `filesystem` is a **local stdio** server scoped to the project directory (`./`).
- `internal-api` is a **remote HTTP** server; the token comes from `${INTERNAL_MCP_TOKEN}` via environment expansion — **no secret in the file**.
- Because `.mcp.json` is committed, every teammate gets these servers automatically (Claude will ask once to approve project servers).

## 2. Provide the secret out-of-band

```bash
# in your shell profile or a local, gitignored env file
export INTERNAL_MCP_TOKEN="…"
```

## 3. Add via CLI instead (equivalent)

If you prefer the CLI to hand-editing:

```bash
claude mcp add filesystem -s project -- npx -y @modelcontextprotocol/server-filesystem ./
claude mcp add --transport http internal-api -s project https://mcp.your-company.com/mcp \
  --header "Authorization: Bearer ${INTERNAL_MCP_TOKEN}"
```

## 4. Use it

```
/mcp                         # see connected servers, their tools, and auth status
> List the files in src/ using the filesystem server.
> Fetch open incidents from internal-api and summarize them.
```

Tools appear to Claude as `mcp__filesystem__*` and `mcp__internal-api__*`.

## 5. Verify & keep it lean

```bash
claude mcp list              # confirm both servers are connected
claude mcp remove filesystem # remove when you no longer need it (frees context)
```

> 🔒 Reminder: an MCP server can act with the access you give it, and tool *results* are untrusted input. Only add servers you trust, scope tokens to read-only where you can, and don't let Claude auto-act on fetched content for sensitive operations.

➡️ Back to [best practices](best-practices.md) · See `.mcp.json` in the [reference setup](../../implementation/).
