#!/usr/bin/env bash
printf '%s\n' "=== COMMAND LOG: AFFECTED SECTION ==="
sed -n '75,125p' evidence/command-log.md

printf '\n%s\n' "=== UPDATED DOCUMENT SIZES ==="
wc -l evidence/command-log.md evidence/session-log.md \
  evidence/json-rpc-register.md experiments/01-evm-execution.md

printf '\n%s\n' "=== CORRUPTION MARKERS ==="
grep -nE 'unsds|CMD-053-update|tee evidence/raw/comman|EOF' \
  evidence/command-log.md evidence/session-log.md \
  evidence/json-rpc-register.md experiments/01-evm-execution.md
