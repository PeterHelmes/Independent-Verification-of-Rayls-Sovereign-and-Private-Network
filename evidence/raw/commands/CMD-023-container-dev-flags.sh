#!/usr/bin/env bash
C="independent-verification-of-rayls-sovereign-and-private-network-privacy-node-a-1"

docker exec "$C" /usr/local/bin/rayls dev --help 2>&1 \
  | grep -E 'Usage:|--instance|--datadir|--http.port|--no-dashboard|--with-unused-ports'
