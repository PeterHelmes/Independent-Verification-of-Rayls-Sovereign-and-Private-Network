#!/usr/bin/env bash
printf '%s\n' "=== MODIFIED TRACKED FILES ==="
git diff --stat

printf '\n%s\n' "=== UNTRACKED FILE COUNTS ==="
git status --short | awk '
  /^\?\?/ {
    if ($2 ~ /^evidence\/raw\/commands\/CMD-[0-9]+-/) commands++
    else print "Other untracked: " $2
    next
  }
  {modified++}
  END {
    printf "Command archive files: %d\nModified tracked files: %d\n", commands, modified
  }
'

printf '\n%s\n' "=== IGNORE STATUS ==="
git check-ignore docker-compose.yaml .local-evidence/CMD-062-originals/CMD-048-compose-safety-check.txt

printf '\n%s\n' "=== WHITESPACE CHECK ==="
git diff --check && echo "PASS"
