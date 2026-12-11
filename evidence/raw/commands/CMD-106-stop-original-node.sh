#!/usr/bin/env bash

printf '%s\n' "=== STOP ORIGINAL PRIVACY NODE A ==="
docker compose stop privacy-node-a

printf '\n%s\n' "=== VERIFY ORIGINAL CONTAINER STATUS ==="
docker ps -a --filter \
  name=independent-verification-of-rayls-sovereign-and-private-network-privacy-node-a-1 \
  --format 'table {{.Names}}\t{{.Status}}\t{{.Ports}}'

printf '\n%s\n' "=== VERIFY PERSISTENT VOLUME STILL EXISTS ==="
docker volume inspect independent-verification-of-rayls-sovereign-and-private-network_privacy-node-a-data \
  --format 'Volume={{.Name}} Driver={{.Driver}}'
