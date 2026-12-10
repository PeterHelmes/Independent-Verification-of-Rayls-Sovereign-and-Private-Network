#!/usr/bin/env bash
export PATH="$HOME/.foundry/bin:$PATH"
foundryup
printf '\n=== CAST VERSION ===\n'
cast --version
