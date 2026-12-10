#!/usr/bin/env bash
export PATH="$HOME/.foundry/bin:$PATH"
MNEMONIC="test test test test test test test test test test test junk"

printf '=== DERIVED DEVELOPMENT ADDRESS ===\n'
cast wallet address --mnemonic "$MNEMONIC" --mnemonic-index 1
