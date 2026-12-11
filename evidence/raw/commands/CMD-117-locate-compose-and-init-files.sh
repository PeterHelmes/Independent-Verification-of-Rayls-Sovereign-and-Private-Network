#!/usr/bin/env bash

printf '%s\n' "=== COMPOSE FILES IN WORKSPACES ==="
find /workspaces -type f \
  \( -name 'docker-compose.yaml' -o -name 'docker-compose.yml' \) \
  -print 2>/dev/null

echo
printf '%s\n' "=== COMPOSE FILES IN TEMPORARY AREA ==="
find /tmp -maxdepth 5 -type f \
  \( -name 'docker-compose.yaml' -o -name 'docker-compose.yml' \) \
  -print 2>/dev/null

echo
printf '%s\n' "=== SURVIVING INITIALIZATION DIRECTORY ==="
ls -la /tmp/rayls-experiment-02/docker-init

echo
printf '%s\n' "=== POSTGRES MOUNT CONFIGURATION ==="
docker inspect rayls-experiment-02-postgres-1 \
  --format '{{json .Mounts}}'
