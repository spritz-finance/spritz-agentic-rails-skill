# Spritz Agentic Fiat Rails Skill

A reusable skill for giving AI agents controlled access to an individual
Spritz **End User account** without exposing a raw credential.

The skill teaches agents to:

- use the reviewed Spritz MCP tools;
- preserve the End User principal and account owner's authority;
- rely on a human-approved, scoped device grant;
- keep credentials in the Spritz CLI/system keychain path; and
- require explicit confirmation at destination, quote, and funding/signing
  boundaries.

This is not a Developer workspace-agent surface. Developer integrations for an
individual or organization use separate HMAC/scoped credentials and remain outside this
skill's tool contract.

## Install

Clone into the skill directory used by the agent platform, for example:

```bash
git clone https://github.com/spritz-finance/spritz-agentic-rails-skill.git ~/.claude/skills/spritz-fiat-rails
```

Install the [`spritz` CLI](https://spritz.finance/install). Its credential broker
launches the reviewed, version-pinned Spritz MCP package; do not add a second
direct MCP installation for local use.

## Human setup

The owner of the affected Spritz account initiates and approves End User device
access. The agent must not create the account, perform identity verification,
approve its own grant, or request a raw key.

```bash
spritz auth device start --access user
spritz auth device complete
```

Then configure the MCP client to launch `spritz auth mcp --access user` as its
long-lived stdio server. Do not run the broker as a one-time setup step. Do not
store a key in argv, `.env`, MCP JSON, agent configuration, or a plaintext file.

Developer integrations use one separately established, human-owned workspace for an
individual or organization and separate HMAC credentials. See the
[Developer Access guide](https://docs.spritz.finance/guides/developer-access);
never substitute a Developer credential for the End User account grant.

## Contents

- `SKILL.md` — core workflow and mandatory boundaries
- `references/setup.md` — End User approval and credential broker setup
- `references/security.md` — confirmation and credential rules
- `references/payments.md` — current quote/fulfillment workflow
- `references/bank-accounts.md` — current bank-destination fields

## Validate

```bash
./scripts/validate.sh
```

## License

MIT
