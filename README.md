# Spritz Agentic Fiat Rails Skill

A reusable skill for giving AI agents access to Spritz fiat rails without giving
the agent legal authority or a raw Production credential.

The skill teaches agents to:

- use the reviewed Spritz MCP tools;
- distinguish pre-production Developer Access from commercial Production;
- rely on a human-approved, scoped device grant;
- keep credentials in the Spritz CLI/system keychain path; and
- require explicit confirmation at destination, quote, and funding/signing
  boundaries.

## Install

Clone into the skill directory used by the agent platform, for example:

```bash
git clone https://github.com/spritz-finance/spritz-agentic-rails-skill.git ~/.claude/skills/spritz-fiat-rails
```

Install the [`spritz` CLI](https://spritz.finance/install) and the
[`@spritz-finance/mcp-server`](https://github.com/spritz-finance/spritz-mcp-server).

## Human setup

A human administrator enrolls the legal entity at
[console.spritz.finance](https://console.spritz.finance), accepts the Developer
Terms for Sandbox or requests Live Test, and approves a scoped device grant.
Production is contracted and credentialed separately. The agent must not
perform any of those human-only steps.

Local MCP clients should launch through:

```bash
spritz auth mcp
```

Do not store a key in argv, `.env`, MCP JSON, agent configuration, or a plaintext
file.

The current CLI device flow is an existing Spritz user-account flow, not yet a
Developer Access workspace grant. `spritz auth device start --access developer`
fails closed until the platform supports it. Do not bypass that control.

## Contents

- `SKILL.md` — core workflow and mandatory boundaries
- `references/setup.md` — human enrollment and credential broker setup
- `references/security.md` — confirmation and credential rules
- `references/payments.md` — current quote/fulfillment workflow
- `references/bank-accounts.md` — current bank-destination fields

## Validate

```bash
python /path/to/skill-creator/scripts/quick_validate.py .
```

## License

MIT
