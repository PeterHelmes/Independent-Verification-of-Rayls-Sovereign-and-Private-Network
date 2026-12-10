#!/usr/bin/env bash

python3 - <<'PY'
from pathlib import Path
import re
import subprocess

root = Path("evidence/raw/commands")
token = "RL_BLS" + "_PASSPHRASE"
pattern = re.compile(re.escape(token) + r"\s*=\s*(?![\"']?\[REDACTED\])[^ \t\r\n]+")

files = sorted(
    p for p in root.iterdir()
    if p.is_file() and p.suffix in {".sh", ".txt", ".log"}
)

matches = []
for path in files:
    try:
        content = path.read_text(errors="replace")
    except OSError:
        continue
    if pattern.search(content):
        matches.append(path.name)

scripts = sorted(root.glob("CMD-*.sh"))
syntax_errors = []
for path in scripts:
    result = subprocess.run(
        ["bash", "-n", str(path)],
        capture_output=True,
        text=True
    )
    if result.returncode:
        syntax_errors.append(path.name)

print(f"Command archive text files scanned: {len(files)}")
print(f"Unredacted assignment-pattern matches: {len(matches)}")
for name in matches:
    print(f"MATCH: {name}")

print(f"Archived shell scripts checked: {len(scripts)}")
print(f"Bash syntax errors: {len(syntax_errors)}")
for name in syntax_errors:
    print(f"SYNTAX ERROR: {name}")
PY

printf '\n%s\n' "=== LOCAL FILE EXCLUSIONS ==="
git check-ignore -v docker-compose.yaml .local-evidence/CMD-062-originals 2>&1

printf '\n%s\n' "=== WHITESPACE CHECK ==="
git diff --check
printf 'git diff --check exit: %s\n' "$?"
