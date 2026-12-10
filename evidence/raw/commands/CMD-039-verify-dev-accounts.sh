#!/usr/bin/env bash
RPC="http://127.0.0.1:8546"

rpc() {
  curl -sS --max-time 5 "$RPC" \
    -H 'Content-Type: application/json' \
    --data "{\"jsonrpc\":\"2.0\",\"method\":\"$1\",\"params\":$2,\"id\":1}" |
    jq -r '.result // .error.message // "no result"'
}

printf '=== CHAIN ID ===\n'
rpc eth_chainId '[]'

for ADDRESS in \
  0x70997970C51812dc3A010C7d01b50e0d17dc79C8 \
  0x3C44CdDdB6a900fa2b585dd299e03d12FA4293BC \
  0x90F79bf6EB2c4f870365E785982E1f101E93b906
do
  printf '\n=== %s ===\n' "$ADDRESS"
  printf 'Balance: '
  rpc eth_getBalance "[\"$ADDRESS\",\"latest\"]"
  printf 'Nonce:   '
  rpc eth_getTransactionCount "[\"$ADDRESS\",\"latest\"]"
done

printf '\n=== FOUNDRY CAST ===\n'
command -v cast || echo "cast not installed"
