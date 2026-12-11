#!/usr/bin/env bash

printf '%s\n' "=== EXPERIMENT DIRECTORY ==="
if [ -d /tmp/rayls-experiment-02 ]; then
  ls -la /tmp/rayls-experiment-02
else
  echo "Directory /tmp/rayls-experiment-02 is missing"
fi

echo
printf '%s\n' "=== RETAINED EXPERIMENT 2 CONTAINERS ==="
docker ps -a --filter "name=rayls-experiment-02" \
  --format 'table {{.Names}}\t{{.Status}}\t{{.Image}}'
