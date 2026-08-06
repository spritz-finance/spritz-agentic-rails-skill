# Spritz Agentic Fiat Rails Skill

A reusable skill for giving AI agents controlled access to an individual
Spritz **End User account** without exposing a raw credential.

The skill teaches agents to:

- use the reviewed GET-only Spritz MCP tools when a compatible connection is
  already available;
- preserve the End User principal and account owner's authority;
- rely on a human-approved, scoped device grant;
- never bypass the current fail-closed CLI broker; and
- stop before destination, quote, transaction, funding, signing, or submission
  mutations.

This is not a Developer workspace-agent surface. Developer integrations for an
individual or organization use separate HMAC/scoped credentials and remain outside this
skill's tool contract.

## Install

Clone into the skill directory used by the agent platform, for example:

```bash
git clone https://github.com/spritz-finance/spritz-agentic-rails-skill.git ~/.claude/skills/spritz-fiat-rails
```

Install the [`spritz` CLI](https://spritz.finance/install). Its current
`spritz auth mcp --access user` boundary is intentionally fail-closed: the CLI
does not pass a keychain credential to a package launched through an ambient
Node/npm runtime. Do not add a raw-key or direct-package workaround.

## Human setup

The owner of the affected Spritz account initiates and approves End User device
access. The agent must not create the account, perform identity verification,
approve its own grant, or request a raw key.

```bash
spritz auth device start --access user
spritz auth device complete
```

The device grant does not make the MCP tools available in the current release.
Wait for Spritz to ship an integrity-verifiable packaged broker. Do not store a
key in argv, `.env`, MCP JSON, agent configuration, or a plaintext file. The
standalone MCP server documents a disposable Sandbox/test operator path, but
this skill must not use it with a Production End User account.

Developer integrations use one separately established, human-owned workspace for an
individual or organization and separate HMAC credentials. See the
[Developer Access guide](https://docs.spritz.finance/guides/developer-access);
never substitute a Developer credential for the End User account grant.

## Contents

- `SKILL.md` — core workflow and mandatory boundaries
- `references/setup.md` — End User approval and the fail-closed broker boundary
- `references/security.md` — confirmation and credential rules
- `references/payments.md` — read-only off-ramp and quote inspection
- `references/bank-accounts.md` — masked destination inspection

## Validate

```bash
./scripts/validate.sh
```

## License

MIT
