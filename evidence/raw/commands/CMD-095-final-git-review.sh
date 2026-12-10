#!/usr/bin/env bash
printf '%s\n' "=== GIT STATUS ==="
git status --short --untracked-files=all

printf '\n%s\n' "=== TRACKED DIFF SUMMARY ==="
git diff --stat

printf '\n%s\n' "=== UNTRACKED NON-IGNORED FILES ==="
git ls-files --others --exclude-standard

printf '\n%s\n' "=== WHITESPACE CHECK ==="
git diff --check
printf 'git diff --check exit: %s\n' "$?"

printf '\n%s\n' "=== REQUIRED LOCAL EXCLUSIONS ==="
git check-ignore docker-compose.yaml .local-evidence/CMD-062-originals 2>/dev/null
