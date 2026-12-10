#!/usr/bin/env bash
C="independent-verification-of-rayls-sovereign-and-private-network-privacy-node-a-1"

printf '\n=== DEV RUNTIME OPTIONS ===\n'
docker exec "$C" /usr/local/bin/rayls dev --help 2>&1 \
  | grep -iE 'Usage:|port|datadir|rpc|dashboard|chain|no-dashboard'
