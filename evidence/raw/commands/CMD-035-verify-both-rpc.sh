#!/usr/bin/env bash
for PORT in 8545 8546; do
  echo "=== PORT $PORT ==="
  for METHOD in eth_chainId eth_blockNumber eth_accounts; do
    curl -sS --max-time 5 \
      -H 'Content-Type: application/json' \
      --data "{\"jsonrpc\":\"2.0\",\"method\":\"$METHOD\",\"params\":[],\"id\":1}" \
      "http://127.0.0.1:$PORT" |
      jq -c '{result,error}'
  done
done
