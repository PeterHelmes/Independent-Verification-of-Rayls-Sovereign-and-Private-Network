#!/usr/bin/env bash

RPC="http://127.0.0.1:8545"
ADDRESS="0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266"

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

rpc_call eth_getBalance "[\"$ADDRESS\",\"latest\"]"
rpc_call eth_getTransactionCount "[\"$ADDRESS\",\"latest\"]"
rpc_call eth_getCode "[\"$ADDRESS\",\"latest\"]"
