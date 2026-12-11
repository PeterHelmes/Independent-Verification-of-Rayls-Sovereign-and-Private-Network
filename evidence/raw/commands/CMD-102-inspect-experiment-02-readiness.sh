#!/usr/bin/env bash

printf '%s\n' "=== RAYLS CLI ==="
if command -v rayls >/dev/null 2>&1; then
  rayls --version
  rayls init --help 2>&1 | head -45
else
  echo "Rayls CLI not found in PATH"
fi

printf '\n%s\n' "=== EXISTING CONTAINERS ==="
docker ps -a --format 'table {{.Names}}\t{{.Status}}\t{{.Ports}}'

printf '\n%s\n' "=== DOCKER RESOURCE SUMMARY ==="
docker info --format 'Docker server: {{.ServerVersion}}'
