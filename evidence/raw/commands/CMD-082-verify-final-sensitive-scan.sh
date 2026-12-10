#!/usr/bin/env bash
printf '%s\n' "=== CMD-075 SYNTAX ==="
bash -n evidence/raw/commands/CMD-075-inspect-assignment-context.sh
echo "PASS"

printf '\n%s\n' "=== COMMAND ARCHIVE ASSIGNMENT SCAN ==="
python3 - <<'PY'
from pathlib import Path
import re

root = Path("evidence/raw/commands")
pattern = re.compile(r'RL_BLS_PASSPHRASE\s*=\s*["\']?local["\']?')
matches = []

for p in root.iterdir():
    if p.is_file() and p.suffix in {".sh", ".txt", ".log"}:
        for n, line in enumerate(p.read_text(errors="replace").splitlines(), 1):
            if pattern.search(line):
                matches.append((p.name, n))

print(f"Matches: {len(matches)}")
for name, number in matches:
    print(f"{name}:{number}")
PY

printf '\n%s\n' "=== ALL COMMAND SCRIPT SYNTAX ==="
python3 - <<'PY'
from pathlib import Path
import subprocess

scripts = sorted(Path("evidence/raw/commands").glob("CMD-*.sh"))
errors = []
for p in scripts:
    r = subprocess.run(["bash", "-n", str(p)], capture_output=True)
    if r.returncode:
        errors.append(p.name)

print(f"Scripts checked: {len(scripts)}")
print(f"Syntax errors: {len(errors)}")
for name in errors:
    print(name)
PY
