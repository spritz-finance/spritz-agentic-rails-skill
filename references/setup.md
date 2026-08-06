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

The current CLI broker is intentionally fail-closed. It does not pass a
keychain credential to a package resolved through an ambient Node/npm runtime,
because that is not a credential-security boundary against same-user local
code. Device authorization does not make the MCP tools available in this
release.

Do not ask the account owner to paste a key, add it to agent configuration, or
launch a mutable package with a Production credential. Wait for Spritz to ship
an integrity-verifiable packaged broker. Use this skill only when an operator
has already provided a compatible reviewed connection.

Developer integrations instead start with one human-owned workspace for an individual
or organization in the
[Developer Console](https://console.spritz.finance/register) and use the HMAC
credential issued for that approved environment. That is outside this End User
tool contract; do not retry with a substituted credential.

## Verify without exposing secrets

Never print, echo, or ask the agent to repeat a key. Confirm the account owner,
principal, environment, and scopes before reading account data. The current
reviewed MCP surface is GET-only and must not be treated as payment authority.
