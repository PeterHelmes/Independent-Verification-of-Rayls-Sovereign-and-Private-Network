#!/usr/bin/env bash

printf '%s\n' "=== ACTUAL GIT HISTORY ==="
git log -3 --format='%h %cI %s'

printf '\n%s\n' "=== COMMAND RECORD COMPLETENESS ==="
for ID in $(seq -w 8 50); do
  for EXT in sh txt; do
    FILE="evidence/raw/commands/CMD-${ID}-"
    COUNT=$(find evidence/raw/commands -maxdepth 1 -name "CMD-${ID}-*.${EXT}" | wc -l)
    [ "$COUNT" -eq 1 ] || printf 'CMD-%s %s files: %s\n' "$ID" "$EXT" "$COUNT"
  done
done
printf 'Command scripts: %s\n' "$(find evidence/raw/commands -maxdepth 1 -name 'CMD-*.sh' | wc -l)"
printf 'Command outputs: %s\n' "$(find evidence/raw/commands -maxdepth 1 -name 'CMD-*.txt' | wc -l)"

printf '\n%s\n' "=== TRANSFER EVIDENCE ==="
grep -hE '0xdc8b2e0d|0x92625e0e|0x228f|0x5208|999999999999999999978999|1000000000000000000000001|0x7e1|2017' \
  evidence/raw/commands/CMD-035-*.txt \
  evidence/raw/commands/CMD-043-*.txt \
  evidence/raw/commands/CMD-044-*.txt \
  evidence/raw/commands/CMD-045-*.txt \
  evidence/raw/commands/CMD-046-*.txt 2>/dev/null

printf '\n%s\n' "=== WORKING TREE ==="
git status --short
