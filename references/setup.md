# Setup and Developer Access

## Human-only enrollment

A human authorized to bind the legal entity must use
`https://console.spritz.finance` to:

1. Create or select the developer workspace.
2. Accept the current Developer Terms for the legal entity.
3. Start in **Sandbox** or request the separately gated **Live Test** state.
4. For **Production**, leave Developer Access and complete the separate
   verification and commercial agreements.
5. Approve the device's requested scopes and expiry.

An AI agent may present the link and device code. It must not click acceptance,
answer KYC/KYB questions, impersonate an officer, or receive a raw Production
key.

## Environment gates

| Environment | Funds | Required gate |
|---|---|---|
| Sandbox | Simulated | Developer Terms accepted by a human for the legal entity |
| Live Test | Real, limited | Preliminary business verification, compliance approval, server-enforced limits |
| Production | Real | Full business verification and executed commercial agreements |

Never use a Production key to simulate a missing Sandbox or Live Test grant.

## Local credential flow

Install the Spritz CLI, then have the human start and approve device access:

```bash
spritz auth device start --access developer
spritz auth device complete
spritz auth mcp
```

The deployed device endpoint currently authorizes an existing Spritz **user
account** at `app.spritz.finance`. It is not a workspace/integrator grant, so the
Developer Access command and local MCP broker must fail closed until platform
support exists. Do not retry in user mode as a workaround.

Launch the MCP server through the keychain-backed credential broker:

```bash
spritz auth mcp
```

Example MCP client entry:

```json
{
  "mcpServers": {
    "spritz": {
      "command": "spritz",
      "args": ["auth", "mcp"]
    }
  }
}
```

The CLI broker starts only the reviewed MCP server and does not accept an
arbitrary child command. The MCP server does not read `.env`, arbitrary
credential commands, or legacy plaintext key files. Secret-managed CI may
explicitly inject `SPRITZ_API_KEY`.
Do not place a key in argv or agent configuration.

## Verify without exposing secrets

Never print, echo, or ask the agent to repeat a key. Confirm that the workspace,
environment, scopes, and expiry shown by the future Developer Console grant and
CLI status contract match the intended task before enabling mutations.
