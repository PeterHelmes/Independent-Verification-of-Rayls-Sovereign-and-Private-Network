#!/usr/bin/env bash
for FILE in \
  evidence/command-log.md \
  evidence/session-log.md \
  evidence/json-rpc-register.md \
  experiments/01-evm-execution.md \
  reports/final-findings.md
do
  printf '\n=== %s ===\n' "$FILE"
  wc -l "$FILE"
  grep -nE '^#{1,3} ' "$FILE"
done
