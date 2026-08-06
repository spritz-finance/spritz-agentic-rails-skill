# Off-Ramp Quotes and Fulfillment

Use the MCP tools derived from Spritz's reviewed OpenAPI specification. Do not
use the obsolete `/v1/payments` examples from earlier versions of this skill.

## Create a quote

Call `create_off_ramp_quote` with:

| Field | Required | Meaning |
|---|---|---|
| `accountId` | Yes | Approved destination ID |
| `amount` | Yes | Decimal string |
| `chain` | Yes | Funding blockchain |
| `amountMode` | No | `output` (exact fiat, default) or `input` (exact crypto) |
| `rail` | No | `ach_standard`, `rtp`, `wire`, `eft`, `sepa`, `push_to_debit`, or `bill_pay` |
| `tokenAddress` | No | Token contract address; use the contract, not a symbol |
| `memo` | No | Payment note for bank-account payments |

Use only chains and fields currently accepted by the tool schema. Do not infer a
token address from a symbol without verifying chain and contract.

Before the call, apply the quote gate in [security.md](security.md).

## Fulfillment

Inspect the returned `fulfillment` field.

### `send_to_address`

Present the returned input token, exact amount, destination address, chain, and
expiry. Require a separate explicit confirmation before asking the
operator-controlled wallet to send. Never reuse an expired address or amount.

### `sign_transaction`

Call `get_off_ramp_transaction` with the quote ID and sender address. The result
may contain EVM contract address/calldata/value or a serialized Solana
transaction. Present the current payload and require a separate explicit human
confirmation before signing or submitting it.

## Status

- Use `get_off_ramp_quote` to refresh a quote.
- Use `list_off_ramps` to monitor transfers and filter by supported fields.
- Report the API status exactly. Submitted, queued, or in flight is not
  completed.

If the quote, fee, amount, destination, environment, or fulfillment payload
changes after confirmation, stop and reconfirm.
