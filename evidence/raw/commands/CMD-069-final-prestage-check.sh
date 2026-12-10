#!/usr/bin/env bash
MISSING=0
BAD=0

for N in $(seq 8 68); do
  ID=$(printf '%03d' "$N")
  SH=(evidence/raw/commands/CMD-${ID}-*.sh)
  TXT=(evidence/raw/commands/CMD-${ID}-*.txt)
  if [ ! -f "${SH[0]}" ] || [ ! -f "${TXT[0]}" ] || \
     [ "${#SH[@]}" -ne 1 ] || [ "${#TXT[@]}" -ne 1 ]; then
    echo "Incomplete CMD-$ID pair"
    MISSING=$((MISSING + 1))
  elif ! bash -n "${SH[0]}"; then
    echo "Syntax error: ${SH[0]}"
    BAD=$((BAD + 1))
  fi
done

printf 'Pairs checked: 61\nIncomplete: %s\nSyntax errors: %s\n' "$MISSING" "$BAD"

printf '\n=== PASSPHRASE LEAK SCAN ===\n'
if grep -lE 'RL_BLS_PASSPHRASE[[:space:]]*=[[:space:]]*local([[:space:]]|$)' evidence/raw/commands/*.txt; then
  echo "FAIL: literal value remains"
else
  echo "PASS: no literal value in archived outputs"
fi

printf '\n=== DIFF CHECK ===\n'
git diff --check && echo "PASS"

printf '\n=== EXCLUSIONS ===\n'
git check-ignore -q docker-compose.yaml && echo "Compose excluded"
git check-ignore -q .local-evidence/CMD-062-originals/CMD-048-compose-safety-check.txt && echo "Original backups excluded"

printf '\n=== STATUS ===\n'
git status --short | tail -10
