#!/usr/bin/env bash
RPC="http://127.0.0.1:8546"
TX="0xdc8b2e0d48ae6db0d4e6df2dd1fb433abd0af6346e6bb11eea0f9b563a2069ab"

curl -sS --max-time 10 "$RPC" \
  -H 'Content-Type: application/json' \
  --data "{\"jsonrpc\":\"2.0\",\"method\":\"eth_getTransactionByHash\",\"params\":[\"$TX\"],\"id\":1}" |
  jq '.result | {hash,from,to,value,blockNumber,blockHash,transactionIndex,nonce,gas,gasPrice}'
