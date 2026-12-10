#!/usr/bin/env bash
NAME="rayls-experiment-01-dev"

printf '=== DOCKER PORTS ===\n'
docker port "$NAME"

printf '\n=== LISTENING SOCKETS ===\n'
docker exec "$NAME" /bin/sh -c \
  'grep -iE "1: 00000000:|:2186|:2185" /proc/net/tcp /proc/net/tcp6 2>/dev/null | head -8'

printf '\n=== RPC-RELATED LOGS ===\n'
docker logs "$NAME" 2>&1 | grep -iE 'http|rpc|listen|854[0-9]|error|warn' | tail -12
