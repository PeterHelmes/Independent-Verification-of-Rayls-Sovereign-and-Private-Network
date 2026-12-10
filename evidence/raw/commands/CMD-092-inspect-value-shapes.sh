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
pattern = re.compile(re.escape(token) + r"\s*=\s*(.*)")

for name in files:
    path = Path("evidence/raw/commands") / name
    for number, line in enumerate(path.read_text(errors="replace").splitlines(), 1):
        match = pattern.search(line)
        if not match:
            continue

        rhs = match.group(1).strip()
        value = rhs.strip("\"'").rstrip("\\,;").strip()
        if value.startswith(("[REDACTED]", "[VALUE MASKED]")):
            category = "REDACTED PLACEHOLDER"
        elif value == "local":
            category = "LOCAL DEVELOPMENT VALUE"
        elif value.startswith(("$", "${")):
            category = "VARIABLE REFERENCE"
        elif value.startswith(("'", '"')):
            category = "QUOTED VALUE — REVIEW"
        elif not value or value.startswith("#"):
            category = "EMPTY OR COMMENT"
        else:
            category = "LITERAL VALUE — REVIEW"

        print(f"{name}:{number}: {category}; value_length={len(value)}")
PY
