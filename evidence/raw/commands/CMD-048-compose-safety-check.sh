#!/usr/bin/env bash
printf '=== COMPOSE CONFIGURATION (SANITIZED) ===\n'
grep -nE 'image:|container_name:|ports:|volumes:|environment:|RL_|PASSWORD|TOKEN|SECRET|PRIVATE|KEY=' docker-compose.yaml |
  sed -E 's/(PASSWORD|TOKEN|SECRET|PRIVATE|KEY|PASSPHRASE)([^:]*: *).*/\1\2<redacted>/I'

printf '\n=== RAYLS CLI ===\n'
if test -x "$HOME/.local/bin/rayls"; then
  "$HOME/.local/bin/rayls" version 2>&1 | tail -3
else
  echo "Rayls CLI binary not found at expected path"
fi

printf '\n=== IGNORE RULES ===\n'
if test -f .gitignore; then cat .gitignore; else echo "No .gitignore"; fi
