#!/usr/bin/env bash

printf '%s\n' "=== INITIALIZE ISOLATED RAYLS PRIVATE NETWORK ==="

mkdir -p /tmp/rayls-experiment-02
cd /tmp/rayls-experiment-02 || exit 1

rayls init --full --members 2 --no-blockscout 2>&1 | tee \
  /workspaces/Independent-Verification-of-Rayls-Sovereign-and-Private-Network/evidence/raw/commands/CMD-108-initialize-experiment-02.txt
