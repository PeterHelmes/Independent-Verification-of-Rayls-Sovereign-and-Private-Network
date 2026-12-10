#!/usr/bin/env bash

CONTAINER="independent-verification-of-rayls-sovereign-and-private-network-privacy-node-a-1"

printf '\n=== VALIDATOR KEY GENERATION OPTIONS ===\n'
docker exec "$CONTAINER" /usr/local/bin/rayls keytool generate --help

printf '\n=== DEVELOPMENT COMMAND OPTIONS ===\n'
docker exec "$CONTAINER" /usr/local/bin/rayls dev --help

printf '\n=== NODE COMMAND OPTIONS ===\n'
docker exec "$CONTAINER" /usr/local/bin/rayls node --help
