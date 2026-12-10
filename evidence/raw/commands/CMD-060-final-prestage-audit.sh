#!/usr/bin/env bash
MISSING=0

for N in $(seq 8 59); do
  ID=$(printf '%03d' "$N")
  SH=$(find evidence/raw/commands -maxdepth 1 -name "CMD-${ID}-*.sh" | wc -l)
  TXT=$(find evidence/raw/commands -maxdepth 1 -name "CMD-${ID}-*.txt" | wc -l)
  [ "$SH" -eq 1 ] && [ "$TXT" -eq 1 ] || {
    printf 'CMD-%s scripts=%s outputs=%s\n' "$ID" "$SH" "$TXT"
    MISSING=$((MISSING + 1))
  }
done

printf 'Pairs checked: 52\nIncomplete pairs: %s\n' "$MISSING"

printf '\n=== ARCHIVED LOG TRACKING ===\n'
git check-ignore -q evidence/raw/commands/CMD-022-dev-chain-runtime.log
if [ $? -eq 0 ]; then echo "ERROR: archived log is ignored"; else echo "Archived log is not ignored"; fi

printf '\n=== SENSITIVE VARIABLE OCCURRENCES ===\n'
grep -IlE 'FRPC_URL|VC_RPC_URL|PRIVATE_KEY|MNEMONIC|PASSPHRASE|TOKEN=' \
  evidence/raw/commands/*.txt | while read FILE; do
    printf '%s: ' "$FILE"
    grep -cE 'FRPC_URL|VC_RPC_URL|PRIVATE_KEY|MNEMONIC|PASSPHRASE|TOKEN=' "$FILE"
  done

printf '\n=== WORKING TREE SUMMARY ===\n'
git status --short | tail -8
