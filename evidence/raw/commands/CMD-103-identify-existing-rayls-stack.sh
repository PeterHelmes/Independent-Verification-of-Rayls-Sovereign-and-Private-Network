#!/usr/bin/env bash

printf '%s\n' "=== RAYLS VERSION ==="
rayls version 2>&1

printf '\n%s\n' "=== RAYLS ENVIRONMENT INFO ==="
rayls info 2>&1

printf '\n%s\n' "=== RAYLS STACK STATUS ==="
rayls ps 2>&1

printf '\n%s\n' "=== EXISTING CONTAINER PROJECT IDENTITY ==="
for container in \
  independent-verification-of-rayls-sovereign-and-private-network-privacy-node-a-1 \
  rayls-experiment-01-dev
do
  docker inspect --format \
    'Container={{.Name}} Project={{index .Config.Labels "com.docker.compose.project"}} WorkingDir={{index .Config.Labels "com.docker.compose.project.working_dir"}} ComposeFiles={{index .Config.Labels "com.docker.compose.project.config_files"}}' \
    "$container" 2>&1
done
