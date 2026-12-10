#!/usr/bin/env bash
printf '%s\n' "=== SAVED GITIGNORE ==="
cat .gitignore

printf '\n%s\n' "=== CMD-057 SCRIPT END ==="
tail -8 evidence/raw/commands/CMD-057-add-gitignore.sh

printf '\n%s\n' "=== CMD-057 OUTPUT ==="
cat evidence/raw/commands/CMD-057-add-gitignore.txt

printf '\n%s\n' "=== CMD-058 SCRIPT SYNTAX ==="
bash -n evidence/raw/commands/CMD-057-add-gitignore.sh && echo "CMD-057 syntax OK"
