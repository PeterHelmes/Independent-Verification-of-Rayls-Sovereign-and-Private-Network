#!/usr/bin/env bash

CONTAINER="independent-verification-of-rayls-sovereign-and-private-network-privacy-node-a-1"

printf '\n=== GENERATED DEVELOPMENT ACCOUNT INITIALIZATION ===\n'
sed -n '30,62p' docker-compose.yaml

printf '\n=== NODE RAYLS COMMAND HELP ===\n'
docker exec "$CONTAINER" /usr/local/bin/rayls --help

printf '\n=== KEYTOOL COMMAND HELP ===\n'
docker exec "$CONTAINER" /usr/local/bin/rayls keytool --help
