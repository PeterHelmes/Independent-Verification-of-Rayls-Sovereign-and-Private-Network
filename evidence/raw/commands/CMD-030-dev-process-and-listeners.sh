#!/usr/bin/env bash
NAME="rayls-experiment-01-dev"

printf '=== PROCESS ===\n'
docker top "$NAME" -eo pid,args | head -5

printf '\n=== LISTENING TCP PORTS ===\n'
docker exec "$NAME" /bin/sh -c \
  'awk "NR>1 && \$4==\\"0A\\" {print \$2}" /proc/net/tcp /proc/net/tcp6 2>/dev/null' |
  sort -u | head -12

printf '\n=== RPC STARTUP / ERRORS ===\n'
docker logs "$NAME" 2>&1 |
  grep -iE 'http|rpc|listen|bind|854[0-9]|error|failed' |
  tail -10
