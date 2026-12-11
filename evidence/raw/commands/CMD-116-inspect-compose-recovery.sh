#!/usr/bin/env bash

printf '%s\n' "=== ORIGINAL COMPOSE METADATA ==="
for container in \
  rayls-experiment-02-privacy-node-a-1 \
  rayls-experiment-02-postgres-1 \
  rayls-experiment-02-contracts-1
do
  echo
  echo "--- $container ---"
  docker inspect "$container" --format \
'Project={{index .Config.Labels "com.docker.compose.project"}}
WorkingDir={{index .Config.Labels "com.docker.compose.project.working_dir"}}
ConfigFiles={{index .Config.Labels "com.docker.compose.project.config_files"}}
State={{.State.Status}}
ExitCode={{.State.ExitCode}}
Error={{.State.Error}}'
done
