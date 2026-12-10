#!/usr/bin/env bash
python3 - <<'PY'
from pathlib import Path
import re

root = Path("evidence/raw/commands")
token = "RL_BLS" + "_PASSPHRASE"
pattern = re.compile(re.escape(token) + r"\s*=\s*(?P<rhs>.*)")

counts = {}
for path in sorted(root.iterdir()):
    if not path.is_file() or path.suffix not in {".sh", ".txt", ".log"}:
        continue
    if path.name.startswith("CMD-090-"):
        continue

    for number, line in enumerate(path.read_text(errors="replace").splitlines(), 1):
        match = pattern.search(line)
        if not match:
            continue

        rhs = match.group("rhs").strip().strip("'\"").rstrip("\\")
        if rhs.startswith("[REDACTED]") or rhs.startswith("[VALUE MASKED]"):
            category = "REDACTED_PLACEHOLDER"
        elif rhs == "local":
            category = "LOCAL_DEVELOPMENT_VALUE"
        elif any(x in line for x in ("append(", "grep ", "replacement =", "print(f")):
            category = "CODE_OR_AUDIT_REFERENCE"
        else:
            category = "OTHER_REVIEW_REQUIRED"

        counts[category] = counts.get(category, 0) + 1
        print(f"{path.name}:{number}: {category}")

print("\n=== CATEGORY TOTALS ===")
for category, count in sorted(counts.items()):
    print(f"{category}: {count}")
PY
