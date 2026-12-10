#!/usr/bin/env bash
git add evidence/raw/commands/CMD-099-refresh-stage-and-check.txt \
  evidence/raw/commands/CMD-100-clean-stage-audit-output.txt \
  evidence/raw/commands/CMD-101-focused-final-check.sh

git diff --cached --check -- .gitignore 'evidence/*.md' 'experiments/*.md' 'evidence/raw/commands/*.sh'
printf 'FOCUSED CHECK EXIT: %s\n' "$?"

printf 'STAGED FILES: '
git diff --cached --name-only | wc -l

printf 'UNSTAGED TRACKED FILES: '
git diff --name-only | wc -l
