#!/usr/bin/env bash

printf '%s\n' "=== GITIGNORE ==="
cat .gitignore

printf '\n%s\n' "=== CMD-083 OUTPUT ==="
cat evidence/raw/commands/CMD-083-record-final-sensitive-audit.txt

printf '\n%s\n' "=== COMMAND LOG END ==="
tail -n 18 evidence/command-log.md

printf '\n%s\n' "=== SESSION LOG END ==="
tail -n 14 evidence/session-log.md

printf '\n%s\n' "=== WHITESPACE CHECK ==="
git diff --check
printf 'git diff --check exit: %s\n' "$?"

printf '\n%s\n' "=== TRACKED CHANGE SUMMARY ==="
git diff --stat
