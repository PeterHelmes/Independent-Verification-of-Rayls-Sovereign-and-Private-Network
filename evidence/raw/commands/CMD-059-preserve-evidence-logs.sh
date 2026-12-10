#!/usr/bin/env bash
cat >> .gitignore <<'RULES'

# Preserve archived investigation logs
!evidence/raw/commands/*.log
RULES

printf '%s\n' "=== IGNORE RULES ==="
tail -8 .gitignore

printf '\n%s\n' "=== CMD-022 LOG IGNORE STATUS ==="
git check-ignore -v evidence/raw/commands/CMD-022-dev-chain-runtime.log || echo "CMD-022 log is not ignored."
