#!/usr/bin/env bash
printf '%s\n' "=== COMPOSE CONFIGURATION ==="
grep -nE 'image:|container_name:|ports:|volumes:|RL_[A-Z_]+:|command:' docker-compose.yaml

printf '\n%s\n' "=== IGNORE FILE ==="
if [ -f .gitignore ]; then
  cat .gitignore
else
  echo "No .gitignore exists."
fi

printf '\n%s\n' "=== TOP-LEVEL UNTRACKED FILES ==="
git status --short | head -12
