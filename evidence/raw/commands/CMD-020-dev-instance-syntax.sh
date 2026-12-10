#!/usr/bin/env bash
"$HOME/.local/bin/rayls" dev --help 2>&1 \
  | grep -n -B2 -A3 -E 'instance|with-unused-ports|datadir|no-dashboard'
