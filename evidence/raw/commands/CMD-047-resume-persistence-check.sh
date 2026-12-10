#!/usr/bin/env bash
printf '=== REPOSITORY ===\n'
pwd
git branch --show-current
git status --short

printf '\n=== EVIDENCE FILES ===\n'
for n in $(seq -w 38 46); do
  test -f "evidence/raw/commands/CMD-0${n}-"*.sh 2>/dev/null &&
    echo "CMD-0${n}: present" || echo "CMD-0${n}: check needed"
done

printf '\n=== INSTALLED TOOLS ===\n'
test -x "$HOME/.local/bin/rayls" && "$HOME/.local/bin/rayls" version | head -2
test -x "$HOME/.foundry/bin/cast" && "$HOME/.foundry/bin/cast" --version | head -1

printf '\n=== RAYLS CONTAINERS ===\n'
docker ps -a --filter name=rayls-experiment-01-dev \
  --format '{{.Names}} | {{.Status}}'

printf '\n=== DEVELOPMENT VOLUME ===\n'
docker volume inspect rayls-experiment-01-dev-data \
  --format '{{.Name}} | {{.Mountpoint}}' 2>/dev/null || echo "Volume not found"
