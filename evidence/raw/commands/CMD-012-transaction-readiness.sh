#!/usr/bin/env bash

RPC="http://127.0.0.1:8545"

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

rpc_call eth_accounts '[]'
rpc_call eth_gasPrice '[]'
rpc_call eth_getBlockByNumber '["latest",false]'
rpc_call eth_syncing '[]'
