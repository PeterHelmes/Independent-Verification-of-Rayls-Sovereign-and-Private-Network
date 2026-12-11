#!/usr/bin/env bash

printf '%s\n' "=== RAYLS CLI VERSION ==="
rayls version

echo
printf '%s\n' "=== RAYLS ENVIRONMENT INFORMATION ==="
rayls info

echo
printf '%s\n' "=== RAYLS INIT OPTIONS ==="
rayls init --help
