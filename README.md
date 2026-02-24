# Spritz Agentic Fiat Rails Skill

Give AI agents fiat off-ramp capabilities with [Spritz](https://spritz.finance). Send crypto to real bank accounts.

## What This Is

A skill (structured instructions + reference docs) that teaches AI agents how to use the **Spritz API** to:

- Off-ramp crypto to US bank accounts (ACH)
- Manage bank account payment destinations
- Track payment status and history
- Convert crypto to fiat programmatically

## How It Works

1. Agent initiates a payment via the Spritz API (specifying USD amount and bank account)
2. Spritz returns a crypto deposit address and amount
3. Agent sends crypto to the deposit address using its own wallet
4. Spritz converts the crypto and delivers fiat to the bank account

**Important:** The agent needs its own crypto wallet. This skill handles the fiat rails only — pair it with a wallet skill like [Privy Agentic Wallets](https://github.com/privy-io/privy-agentic-wallets-skill) for a complete setup.

## Use Cases

**Bill Payments**
- Pay rent, utilities, or subscriptions from a crypto treasury
- Schedule recurring payments to vendors
- Auto-pay invoices when they arrive

**Payroll & Disbursements**
- Pay contractors from a DAO treasury
- Distribute earnings to bank accounts
- Process refunds in fiat

**Treasury Management**
- Off-ramp profits to operating bank accounts
- Convert stablecoin holdings to fiat on schedule
- Maintain fiat reserves from crypto revenue

**Agent-to-Bank Payments**
- Agents that earn crypto can pay real-world expenses
- Convert agent earnings to fiat automatically
- Fund bank accounts for downstream purchases

## Quick Start

### 1. Get Your Spritz API Key

1. Log in to your [Spritz dashboard](https://app.spritz.finance)
2. Navigate to **Settings > API Keys**
3. Create a new API key

### 2. Set Environment Variable

```bash
export SPRITZ_API_KEY="your-api-key"
```

### 3. Give the Skill to Your Agent

See platform-specific instructions below.

---

## Usage by Platform

### Claude Code

Install as a skill:

```bash
git clone https://github.com/spritz-finance/spritz-agentic-rails-skill.git ~/.claude/skills/spritz-fiat-rails
```

Or add to a project's `.claude/skills/` directory.

### Claude (claude.ai / Claude Desktop)

Copy the contents of `SKILL.md` into your conversation or project instructions. For payment operations, also share the relevant reference files:

```
Here's a skill for using Spritz fiat rails:

[paste SKILL.md contents]

When I ask about payments, also reference this:

[paste references/payments.md contents]
```

### Cursor

```bash
git clone https://github.com/spritz-finance/spritz-agentic-rails-skill.git .cursor/skills/spritz
```

Then reference it in your Cursor rules or ask:

> "Read the Spritz skill in .cursor/skills/spritz and help me off-ramp USDC to my bank account"

### Windsurf / Codeium

```bash
git clone https://github.com/spritz-finance/spritz-agentic-rails-skill.git .windsurf/skills/spritz
```

### Other Agents (GPT, Gemini, etc.)

Copy `SKILL.md` into your system prompt or conversation. The skill is just markdown — any agent that can read text can use it.

---

## What's Included

```
spritz-fiat-rails/
├── SKILL.md                 # Main instructions + quick reference
└── references/
    ├── setup.md             # API key setup guide
    ├── payments.md          # Payment operations + supported tokens/chains
    ├── bank-accounts.md     # Bank account management
    └── security.md          # Security guide + validation checklist
```

## Supported Chains & Tokens

<!-- TODO: Fill in actual supported chains and tokens -->

| Chain | Tokens |
|-------|--------|
| Ethereum | USDC, USDT, DAI |
| Polygon | USDC, USDT |
| Arbitrum | USDC |
| Optimism | USDC |
| Base | USDC |
| Avalanche | USDC |
| BSC | USDC, BUSD |

## Example: Off-Ramp USDC to a Bank Account

Ask your agent:

> "Send $500 in USDC on Base to my Chase checking account"

The agent will use the skill to:
1. Look up (or create) the bank account destination
2. Create a Spritz payment for $500
3. Receive the deposit address from Spritz
4. Send USDC from its wallet to the deposit address
5. Confirm the payment is processing

## Links

- [Spritz Website](https://spritz.finance)
- [Spritz Dashboard](https://app.spritz.finance)
- [Spritz Documentation](https://docs.spritz.finance)

## License

MIT
