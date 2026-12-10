#!/usr/bin/env bash
git add .gitignore \
  evidence/command-log.md \
  evidence/json-rpc-register.md \
  evidence/session-log.md \
  experiments/01-evm-execution.md \
  evidence/raw/commands/

printf '\n%s\n' "=== STAGED SUMMARY ==="
git diff --cached --stat

printf '\n%s\n' "=== STAGED FILE COUNT ==="
git diff --cached --name-only | wc -l

printf '\n%s\n' "=== STAGED WHITESPACE CHECK ==="
git diff --cached --check
printf 'exit: %s\n' "$?"

printf '\n%s\n' "=== WORKING TREE STATUS ==="
git status --short
