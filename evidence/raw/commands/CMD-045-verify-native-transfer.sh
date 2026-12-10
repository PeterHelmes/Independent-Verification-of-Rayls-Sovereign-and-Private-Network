#!/usr/bin/env bash
export PATH="$HOME/.foundry/bin:$PATH"

RPC="http://127.0.0.1:8546"
TX="0xdc8b2e0d48ae6db0d4e6df2dd1fb433abd0af6346e6bb11eea0f9b563a2069ab"
SENDER="0x70997970C51812dc3A010C7d01b50e0d17dc79C8"
RECIPIENT="0x3C44CdDdB6a900fa2b585dd299e03d12FA4293BC"

echo "=== TRANSACTION ==="
cast tx "$TX" --rpc-url "$RPC" --json |
  jq '{hash,from,to,value,blockNumber,blockHash,transactionIndex}'

echo "=== RECEIPT ==="
cast receipt "$TX" --rpc-url "$RPC" --json |
  jq '{transactionHash,status,blockNumber,blockHash,gasUsed,effectiveGasPrice}'

echo "=== CURRENT ACCOUNT STATE ==="
for ADDRESS in "$SENDER" "$RECIPIENT"; do
  echo "$ADDRESS"
  printf 'Balance: '
  cast balance "$ADDRESS" --rpc-url "$RPC"
  printf 'Nonce:   '
  cast nonce "$ADDRESS" --rpc-url "$RPC"
done
