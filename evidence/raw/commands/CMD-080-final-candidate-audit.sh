#!/usr/bin/env bash
printf '%s\n' "=== CANDIDATE SUMMARY ==="
git status --short

printf '\n%s\n' "=== IGNORED LOCAL FILES ==="
git check-ignore docker-compose.yaml .local-evidence/CMD-062-originals/CMD-048-compose-safety-check.txt

printf '\n%s\n' "=== SECRET ASSIGNMENT SCAN ==="
python3 - <<'PY'
from pathlib import Path
import re

root = Path("evidence/raw/commands")
pattern = re.compile(r'RL_BLS_PASSPHRASE\s*=\s*["\']?local["\']?')
matches = []
for p in root.iterdir():
    if p.is_file() and p.suffix in {".sh", ".txt", ".log"}:
        for i, line in enumerate(p.read_text(errors="replace").splitlines(), 1):
            if pattern.search(line):
                matches.append((p.name, i))
print(f"Matches: {len(matches)}")
for name, line in matches:
    print(f"{name}:{line}")
PY

printf '\n%s\n' "=== WHITESPACE CHECK ==="
git diff --check && echo "PASS"
