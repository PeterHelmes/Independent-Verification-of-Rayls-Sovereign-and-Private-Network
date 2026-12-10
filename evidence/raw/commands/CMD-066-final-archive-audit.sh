#!/usr/bin/env bash
MISSING=0
BAD_SYNTAX=0

for N in $(seq 8 65); do
  ID=$(printf '%03d' "$N")
  SH=(evidence/raw/commands/CMD-${ID}-*.sh)
  TXT=(evidence/raw/commands/CMD-${ID}-*.txt)

  if [ ! -f "${SH[0]}" ] || [ ! -f "${TXT[0]}" ] || \
     [ "${#SH[@]}" -ne 1 ] || [ "${#TXT[@]}" -ne 1 ]; then
    printf 'Incomplete CMD-%s pair\n' "$ID"
    MISSING=$((MISSING + 1))
  elif ! bash -n "${SH[0]}"; then
    printf 'Syntax error: %s\n' "${SH[0]}"
    BAD_SYNTAX=$((BAD_SYNTAX + 1))
  fi
done

printf 'Pairs checked: 58\nIncomplete pairs: %s\nSyntax errors: %s\n' \
  "$MISSING" "$BAD_SYNTAX"

printf '\n=== PASSphrase LEAK CHECK ===\n'
if grep -lE 'RL_BLS_PASSPHRASE[[:space:]]*=[[:space:]]*local([[:space:]]|$)' \
  evidence/raw/commands/*.txt; then
  echo "Review required: literal passphrase remains."
else
  echo "No literal passphrase assignment found in archived outputs."
fi

printf '\n=== IGNORE CHECKS ===\n'
git check-ignore -q docker-compose.yaml && echo "Compose excluded" || echo "ERROR: Compose not excluded"
git check-ignore -q .local-evidence/CMD-062-originals/CMD-048-compose-safety-check.txt && echo "Original backups excluded" || echo "ERROR: backups not excluded"
git check-ignore -q evidence/raw/commands/CMD-056-compose-secret-review.txt && echo "ERROR: evidence ignored" || echo "CMD-056 evidence trackable"

printf '\n=== DIFF VALIDATION ===\n'
git diff --check && echo "Tracked diff whitespace check passed"

printf '\n=== STATUS SUMMARY ===\n'
git status --short | tail -12
