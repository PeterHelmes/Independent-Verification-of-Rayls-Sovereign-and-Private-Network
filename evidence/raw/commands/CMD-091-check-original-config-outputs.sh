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
    re.escape(token) + r"\s*=\s*(\"[^\"]*\"|'[^']*'|\S+)"
)

for name in files:
    path = Path("evidence/raw/commands") / name
    text = path.read_text(errors="replace")
    results = []

    for line in text.splitlines():
        match = pattern.search(line)
        if not match:
            continue
        value = match.group(1).strip("\"'").rstrip("\\,;")
        if value.startswith("[REDACTED]") or value.startswith("[VALUE MASKED]"):
            results.append("REDACTED")
        elif value == "local":
            results.append("LOCAL DEVELOPMENT VALUE")
        else:
            results.append("OTHER VALUE — REVIEW")

    print(f"{name}: {', '.join(results) if results else 'NO MATCH'}")
PY
