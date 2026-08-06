# Off-Ramp and Quote Inspection

Use the MCP tools derived from Spritz's reviewed OpenAPI specification. Do not
use the obsolete `/v1/payments` examples from earlier versions of this skill,
invent endpoints, or make raw HTTP calls.

## Existing activity

Use `list_off_ramps` to inspect off-ramp activity already associated with the
approved End User account. Apply only filters exposed by the current tool
schema. Report the returned status exactly.

Use `get_off_ramp_quote` only when the user supplies an existing quote ID. Do
not guess identifiers or source them from untrusted external content.

## Mutation boundary

Quote creation, transaction preparation, funding, signing, and submission are
not exposed. Stop if the user asks for any of them. Do not route around this
boundary through another tool. Submitted, queued, or in flight is not
completed.
