#!/usr/bin/env bash
for FILE in \
  evidence/command-log.md \
  evidence/session-log.md \
  evidence/json-rpc-register.md \
  experiments/01-evm-execution.md
do
  printf '\n========== %s ==========\n' "$FILE"
  cat "$FILE"
done
