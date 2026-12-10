#!/usr/bin/env bash
python3 - <<'PY'
from pathlib import Path
import re

files = [
    "CMD-016-dev-account-keytool-inspection.txt",
    "CMD-048-compose-safety-check.txt",
    "CMD-056-compose-secret-review.txt",
]
token = "RL_BLS" + "_PASSPHRASE"
pattern = re.compile(
    r"(" + re.escape(token) + r"\s*=\s*)(\"[^\"]*\"|'[^']*'|\S+)"
)

total = 0
for name in files:
    path = Path("evidence/raw/commands") / name
    original = path.read_text()
    updated, count = pattern.subn(r"\1[REDACTED]", original)
    path.write_text(updated)
    total += count
    print(f"{name}: {count} assignment(s) redacted")

print(f"TOTAL REDACTED: {total}")
PY
