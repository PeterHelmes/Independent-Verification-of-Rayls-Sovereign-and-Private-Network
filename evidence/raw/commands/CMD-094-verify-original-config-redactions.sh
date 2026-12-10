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
pattern = re.compile(re.escape(token) + r"\s*=\s*(\S+)")

total = 0
failed = False

for name in files:
    path = Path("evidence/raw/commands") / name
    matches = pattern.findall(path.read_text(errors="replace"))
    redacted = sum(value.startswith("[REDACTED]") for value in matches)
    total += redacted
    ok = len(matches) == redacted
    print(f"{name}: assignments={len(matches)} redacted={redacted} status={'PASS' if ok else 'FAIL'}")
    failed |= not ok

print(f"TOTAL REDACTED: {total}")
print("FINAL STATUS:", "PASS" if total == 5 and not failed else "FAIL")
PY
