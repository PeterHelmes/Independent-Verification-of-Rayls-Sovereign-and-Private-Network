#!/usr/bin/env bash
python3 - <<'PY'
from pathlib import Path
import re

root = Path("evidence/raw/commands")
token = "RL_BLS" + "_PASSPHRASE"
pattern = re.compile(
    re.escape(token) +
    r"\s*=\s*(?P<rhs>\"[^\"]*\"|'[^']*'|\[[^\]]*\]|[^\s,;]+)"
)

review = []
placeholder_count = 0

for path in sorted(root.iterdir()):
    if not path.is_file() or path.suffix not in {".sh", ".txt", ".log"}:
        continue
    if path.name.startswith("CMD-088-"):
        continue

    for number, line in enumerate(path.read_text(errors="replace").splitlines(), 1):
        for match in pattern.finditer(line):
            rhs = match.group("rhs").strip("\"'")
            if rhs in {"[REDACTED]", "[VALUE MASKED]"}:
                placeholder_count += 1
            else:
                review.append((path.name, number))

print(f"Recognized masked references: {placeholder_count}")
print(f"Non-placeholder candidates requiring manual review: {len(review)}")
for name, number in review:
    print(f"REVIEW: {name}:{number}")
PY
