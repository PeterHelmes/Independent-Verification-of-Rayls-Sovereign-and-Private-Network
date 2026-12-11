#!/usr/bin/env bash

printf '%s\n' "=== COMPOSE PROJECT AND SERVICES ==="
grep -nE '^(name:|services:|  [a-zA-Z0-9_-]+:)' docker-compose.yaml

echo
printf '%s\n' "=== POSTGRES CONFIGURATION REFERENCES ==="
grep -n -B 5 -A 18 'postgres:' docker-compose.yaml

echo
printf '%s\n' "=== GIT WORKTREE STATUS ==="
git status --short
