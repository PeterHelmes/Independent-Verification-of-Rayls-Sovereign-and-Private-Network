#!/usr/bin/env bash
ADDRESS="0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266"
RPC="http://127.0.0.1:8546"

for METHOD in eth_getBalance eth_getTransactionCount eth_getCode; do
  PARAMS="[\"$ADDRESS\",\"latest\"]"
  [ "$METHOD" = "eth_getCode" ] && PARAMS="[\"$ADDRESS\",\"latest\"]"
  curl -sS --max-time 5 -H 'Content-Type: application/json' \
    --data "{\"jsonrpc\":\"2.0\",\"method\":\"$METHOD\",\"params\":$PARAMS,\"id\":1}" \
    "$RPC" | jq -c '{result,error}'
done
