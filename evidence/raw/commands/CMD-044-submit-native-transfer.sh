#!/usr/bin/env bash
export PATH="$HOME/.foundry/bin:$PATH"

RPC="http://127.0.0.1:8546"
SENDER_INDEX=1
RECIPIENT="0x3C44CdDdB6a900fa2b585dd299e03d12FA4293BC"
MNEMONIC="test test test test test test test test test test test junk"

printf '=== SUBMIT 1 WEI TRANSFER ===\n'
cast send "$RECIPIENT" \
  --value 1wei \
  --rpc-url "$RPC" \
  --mnemonic "$MNEMONIC" \
  --mnemonic-index "$SENDER_INDEX" \
  --json
