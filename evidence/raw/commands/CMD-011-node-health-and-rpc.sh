#!/usr/bin/env bash

RAYLS="$HOME/.local/bin/rayls"
RPC="http://127.0.0.1:8545"

printf '\n=== RAYLS SERVICE STATUS ===\n'
"$RAYLS" ps

printf '\n=== DOCKER CONTAINER STATUS ===\n'
docker ps --format 'table {{.Names}}\t{{.Status}}\t{{.Ports}}'

rpc_call() {
  METHOD="$1"
  PARAMS="$2"
  printf '\n=== JSON-RPC: %s ===\n' "$METHOD"
  curl -sS --connect-timeout 5 --max-time 15 \
    -w '\nHTTP_STATUS=%{http_code}\n' \
    -H 'Content-Type: application/json' \
    --data "{\"jsonrpc\":\"2.0\",\"method\":\"$METHOD\",\"params\":$PARAMS,\"id\":1}" \
    "$RPC"
}

rpc_call eth_chainId '[]'
rpc_call eth_blockNumber '[]'
rpc_call web3_clientVersion '[]'
rpc_call net_version '[]'
