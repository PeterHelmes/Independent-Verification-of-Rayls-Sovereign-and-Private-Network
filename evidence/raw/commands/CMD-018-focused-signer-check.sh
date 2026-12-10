#!/usr/bin/env bash

C="independent-verification-of-rayls-sovereign-and-private-network-privacy-node-a-1"
R="/usr/local/bin/rayls"

printf '\n=== DEV COMMAND ===\n'
docker exec "$C" "$R" dev --help 2>&1 | head -20

printf '\n=== KEY GENERATION SUBCOMMANDS ===\n'
docker exec "$C" "$R" keytool generate --help 2>&1 \
  | grep -iE 'Usage:|Commands:|ethereum|account|wallet|validator|address|private|key' \
  | head -20
