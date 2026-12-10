#!/usr/bin/env bash
curl -fsSL --connect-timeout 15 --max-time 90 \
  https://foundry.paradigm.xyz \
  -o /tmp/foundry-install.sh || exit 1
bash /tmp/foundry-install.sh
