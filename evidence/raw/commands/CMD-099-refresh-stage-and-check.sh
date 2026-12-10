#!/usr/bin/env bash
git add evidence/raw/commands/

printf '%s\n' "=== CACHED DIFF CHECK ==="
git diff --cached --check
CHECK=$?
printf 'exit: %s\n' "$CHECK"

printf '\n%s\n' "=== CACHED DIFF SUMMARY ==="
git diff --cached --stat

printf '\n%s\n' "=== STAGED FILE COUNT ==="
git diff --cached --name-only | wc -l

printf '\n%s\n' "=== UNSTAGED TRACKED CHANGES ==="
git diff --name-only

exit "$CHECK"
