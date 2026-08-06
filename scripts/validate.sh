#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

first_line="$(sed -n '1p' "$repo_root/SKILL.md")"
second_line="$(sed -n '2p' "$repo_root/SKILL.md")"
third_line="$(sed -n '3p' "$repo_root/SKILL.md")"

test "$first_line" = '---'
test "$second_line" = 'name: spritz-fiat-rails'
case "$third_line" in
  'description: '*) ;;
  *) echo "SKILL.md description is missing" >&2; exit 1 ;;
esac

for reference in setup security payments bank-accounts; do
  test -s "$repo_root/references/$reference.md"
done
test -s "$repo_root/agents/openai.yaml"

grep -Fq 'spritz auth device start --access user' "$repo_root/references/setup.md"
grep -Fq 'intentionally fail-closed' "$repo_root/references/setup.md"
! grep -R -F 'spritz auth mcp --access developer' \
  "$repo_root/README.md" "$repo_root/SKILL.md" "$repo_root/references"
! grep -R -E 'create_bank_account|delete_bank_account|create_off_ramp_quote|get_off_ramp_transaction' \
  "$repo_root/README.md" "$repo_root/SKILL.md" "$repo_root/references"
grep -Fq 'default_prompt: "Use $spritz-fiat-rails ' "$repo_root/agents/openai.yaml"

echo "Spritz agentic rails skill validation passed."
