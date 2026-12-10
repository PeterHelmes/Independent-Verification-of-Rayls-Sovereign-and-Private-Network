#!/usr/bin/env bash
MISSING=0

for N in $(seq 8 51); do
  ID=$(printf '%03d' "$N")
  SH=$(find evidence/raw/commands -maxdepth 1 -name "CMD-${ID}-*.sh" | wc -l)
  TXT=$(find evidence/raw/commands -maxdepth 1 -name "CMD-${ID}-*.txt" | wc -l)

  if [ "$SH" -ne 1 ] || [ "$TXT" -ne 1 ]; then
    printf 'CMD-%s: scripts=%s outputs=%s\n' "$ID" "$SH" "$TXT"
    MISSING=$((MISSING + 1))
  fi
done

printf '\nCommand IDs checked: 44\n'
printf 'Incomplete pairs: %s\n' "$MISSING"
