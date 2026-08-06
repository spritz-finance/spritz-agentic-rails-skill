# End User account setup

## Human-only approval

The owner of the affected Spritz End User account must approve the device
grant. An AI agent may present the device URL and code. It must not create the
account, perform identity verification, click approval, impersonate the owner,
or receive a raw key.

## Principal boundary

This skill and its MCP tools use a scoped End User Bearer credential and act on
that user's bank destinations and off-ramp activity.

Developer workspace integrations are different: they represent an
organization and use HMAC/scoped credentials under a separate tool contract.
The Developer workspace-agent path is not supported here and must remain
fail-closed. Never use a Developer credential with this tool surface or an End
User credential to impersonate a Developer workspace.

## Local credential flow

Install the Spritz CLI, then have the account owner start and approve device
access:

```bash
spritz auth device start --access user
spritz auth device complete
```

Do not run the broker as a one-time setup command; it is a long-lived stdio
server and appears to wait when no MCP client is attached. Configure the MCP
client to launch it, for example:

```json
{
  "mcpServers": {
    "spritz": {
      "command": "spritz",
      "args": ["auth", "mcp", "--access", "user"]
    }
  }
}
```

The CLI broker starts only the reviewed MCP server and does not accept an
arbitrary child command. It reads the credential from the system keychain and
injects it only into the child process. The MCP server does not read `.env`,
arbitrary credential commands, or legacy plaintext key files. Secret-managed
CI may explicitly inject an End User `SPRITZ_API_KEY`. Do not place a key in
argv or agent configuration.

Developer integrations instead start with one human-owned workspace for an individual
or organization in the
[Developer Console](https://console.spritz.finance/register) and use the HMAC
credential issued for that approved environment. That is outside this End User
tool contract; do not retry with a substituted credential.

## Verify without exposing secrets

Never print, echo, or ask the agent to repeat a key. Confirm that the account
owner approved the intended environment and scopes before enabling mutations.
The broker accepts only the exact official API origins
`https://platform.spritz.finance` and `https://sandbox.spritz.finance`.
