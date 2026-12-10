#!/usr/bin/env bash
printf '%s\n' "=== COMMAND LOG END ==="
tail -35 evidence/command-log.md

printf '\n%s\n' "=== SESSION LOG END ==="
tail -20 evidence/session-log.md

printf '\n%s\n' "=== EXPERIMENT 01 END ==="
tail -25 experiments/01-evm-execution.md

printf '\n%s\n' "=== MODIFIED AND UNTRACKED FILE SUMMARY ==="
git status --short | awk '
  /^\?\?/ {untracked++; next}
  {modified++}
  END {printf "Untracked: %d\nModified: %d\n", untracked, modified}
'
