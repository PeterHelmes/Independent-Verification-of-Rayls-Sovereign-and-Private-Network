#!/usr/bin/env bash
export PATH="$HOME/.foundry/bin:$PATH"
RPC="http://127.0.0.1:8546"
ACCOUNT="0x70997970C51812dc3A010C7d01b50e0d17dc79C8"

printf 'Chain ID: '
cast chain-id --rpc-url "$RPC"
printf 'Account:  %s\n' "$ACCOUNT"
printf 'Balance:  '
cast balance "$ACCOUNT" --rpc-url "$RPC"
printf 'Nonce:    '
cast nonce "$ACCOUNT" --rpc-url "$RPC"
