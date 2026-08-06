# Bank Destinations

Prefer an existing approved destination returned by `list_bank_accounts`.

## List

Use `list_bank_accounts`. Present labels and masked identifiers only. Let the
human choose when multiple destinations could satisfy the request.

## Mutation boundary

Creating, editing, or deleting a destination is not exposed by the reviewed MCP
surface. Do not route around that boundary through raw HTTP or another tool.
