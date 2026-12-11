#!/usr/bin/env bash

printf '%s\n' "=== CONTRACTS CONTAINER LOGS ==="
docker logs --tail 100 rayls-experiment-02-contracts-1 2>&1

printf '\n%s\n' "=== CONTRACTS EXIT DETAILS ==="
docker inspect rayls-experiment-02-contracts-1 \
  --format 'Status={{.State.Status}} ExitCode={{.State.ExitCode}} Error={{.State.Error}} FinishedAt={{.State.FinishedAt}}'
