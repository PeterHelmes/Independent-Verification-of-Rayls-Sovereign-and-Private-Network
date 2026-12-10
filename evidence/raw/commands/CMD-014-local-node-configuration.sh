#!/usr/bin/env bash

RAYLS="$HOME/.local/bin/rayls"
CONTAINER="independent-verification-of-rayls-sovereign-and-private-network-privacy-node-a-1"

printf '\n=== RAYLS ENVIRONMENT INFORMATION ===\n'
"$RAYLS" info

printf '\n=== CONTAINER CONFIGURATION METADATA ===\n'
docker inspect "$CONTAINER" --format \
'Image: {{.Config.Image}}
Entrypoint: {{json .Config.Entrypoint}}
Command: {{json .Config.Cmd}}
Mounts: {{range .Mounts}}{{.Type}} {{.Destination}} {{end}}
Compose project: {{index .Config.Labels "com.docker.compose.project"}}
Compose service: {{index .Config.Labels "com.docker.compose.service"}}'

printf '\n=== GENERATED COMPOSE FILE ===\n'
if [ -f docker-compose.yaml ]; then
  ls -lh docker-compose.yaml
else
  printf 'No docker-compose.yaml in repository root.\n'
fi

printf '\n=== REPOSITORY STATUS ===\n'
git status --short
