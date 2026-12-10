#!/usr/bin/env bash
docker exec rayls-experiment-01-dev \
  /usr/local/bin/rayls dev --help 2>&1 |
  grep -A5 -E '^      --http$|^      --http.addr|^      --http.port'
