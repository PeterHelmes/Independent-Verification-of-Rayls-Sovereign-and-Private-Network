#!/usr/bin/env bash
docker exec rayls-experiment-01-dev \
  /usr/local/bin/rayls dev --help 2>&1 |
  grep -iE -C 2 'http|rpc|port|ws|api'
