#!/usr/bin/env bash

FILE="docker-compose.yaml"

printf '\n=== COMPOSE SERVICE AND IMAGE ===\n'
grep -nE '^services:|^  [a-zA-Z0-9_-]+:|^[[:space:]]+image:|^[[:space:]]+container_name:' "$FILE"

printf '\n=== RPC AND SIGNING CONFIGURATION REFERENCES ===\n'
grep -niE 'account|wallet|keystore|sign|private.?key|mnemonic|rpc|8545|chain.?id|genesis|alloc|password' "$FILE" \
  | sed -E 's/(PRIVATE_KEY|MNEMONIC|PASSWORD|TOKEN|SECRET)([^:]*:).*/\1\2 [REDACTED]/I' \
  || true

printf '\n=== COMPOSE CONFIGURATION VALIDATION ===\n'
docker compose -f "$FILE" config --quiet
printf 'Compose configuration is valid.\n'
