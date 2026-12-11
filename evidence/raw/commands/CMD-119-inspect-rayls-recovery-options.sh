#!/usr/bin/env bash

printf '%s\n' "=== RAYLS CLI VERSION ==="
rayls --version

echo
printf '%s\n' "=== RAYLS CLI COMMANDS ==="
rayls --help

echo
printf '%s\n' "=== RAYLS START HELP ==="
rayls start --help

echo
printf '%s\n' "=== SURVIVING EXPERIMENT INITIALIZATION FILES ==="
find /tmp/rayls-experiment-02/docker-init -maxdepth 3 -printf '%y %p\n'
