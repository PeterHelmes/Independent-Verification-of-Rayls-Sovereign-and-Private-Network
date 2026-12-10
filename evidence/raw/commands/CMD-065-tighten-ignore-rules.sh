#!/usr/bin/env bash
python3 - <<'PY'
from pathlib import Path

p = Path(".gitignore")
lines = p.read_text().splitlines()
lines = [line for line in lines if line not in ("*secret*", "*credentials*")]

for rule in (
    ".secrets/",
    "secrets/",
    "credentials.json",
    "credentials.yaml",
    "credentials.yml",
    "docker-compose.yaml",
    ".local-evidence/",
):
    if rule not in lines:
        lines.append(rule)

p.write_text("\n".join(lines) + "\n")
print("Removed broad filename patterns; added specific local-only exclusions.")
PY

printf '\n%s\n' "=== GENERATED CONFIG EXCLUSION ==="
git check-ignore -v --no-index docker-compose.yaml

printf '\n%s\n' "=== EVIDENCE FILE TRACKABILITY ==="
git check-ignore -v --no-index evidence/raw/commands/CMD-056-compose-secret-review.txt || echo "CMD-056 evidence is not ignored"

printf '\n%s\n' "=== LOCAL BACKUP EXCLUSION ==="
git check-ignore -v --no-index .local-evidence/CMD-062-originals/CMD-048-compose-safety-check.txt
