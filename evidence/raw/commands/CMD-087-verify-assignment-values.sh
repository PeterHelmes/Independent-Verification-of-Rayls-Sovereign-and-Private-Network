#!/usr/bin/env bash
python3 - <<'PY'
from pathlib import Path
import re

root = Path("evidence/raw/commands")
token = "RL_BLS" + "_PASSPHRASE"
pattern = re.compile(
    re.escape(token) + r"\s*=\s*(?P<rhs>\"[^\"\n]*\"|'[^'\n]*'|[^\s,;)\]]+)"
)

unredacted = []
redacted = []

for path in sorted(root.iterdir()):
    if not path.is_file() or path.suffix not in {".sh", ".txt", ".log"}:
        continue
    for number, line in enumerate(path.read_text(errors="replace").splitlines(), 1):
        for match in pattern.finditer(line):
            rhs = match.group("rhs").strip("\"'")
            if rhs.startswith("[REDACTED]"):
                redacted.append((path.name, number))
            else:
                unredacted.append((path.name, number))

print(f"Redacted placeholder references: {len(redacted)}")
print(f"Non-placeholder assignment candidates: {len(unredacted)}")
for name, line in unredacted:
    print(f"REVIEW REQUIRED: {name}:{line}")
PY
