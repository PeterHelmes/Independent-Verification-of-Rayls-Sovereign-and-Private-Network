#!/usr/bin/env bash

cd /tmp/rayls-experiment-02 || exit 1

printf '%s\n' "=== EXPERIMENT 2 CONTAINER STATE ==="
date -u
docker compose ps -a
