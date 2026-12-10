#!/usr/bin/env bash

RAYLS="$HOME/.local/bin/rayls"

printf '\n=== RAYLS CLI GENERAL HELP ===\n'
"$RAYLS" --help

printf '\n=== RAYLS INIT HELP ===\n'
"$RAYLS" init --help
