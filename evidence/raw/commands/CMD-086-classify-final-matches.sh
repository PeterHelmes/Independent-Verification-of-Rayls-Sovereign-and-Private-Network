#!/usr/bin/env bash
python3 - <<'PY'
from pathlib import Path
import re

root = Path("evidence/raw/commands")
token = "RL_BLS" + "_PASSPHRASE"
pattern = re.compile(re.escape(token) + r"\s*=\s*(?![\"']?\[REDACTED\])[^ \t\r\n]+")

for path in sorted(root.iterdir()):
    if not path.is_file() or path.suffix not in {".sh", ".txt", ".log"}:
        continue
    for number, line in enumerate(path.read_text(errors="replace").splitlines(), 1):
        for match in pattern.finditer(line):
            rhs = line[match.start():match.end()]
            category = "REVIEW: non-placeholder assignment-like match"
            if re.search(r"=\s*[\"']?\[REDACTED\]", rhs):
                category = "REDACTED PLACEHOLDER"
            safe_line = line[:match.start()] + token + "=[VALUE MASKED]" + line[match.end():]
            print(f"{path.name}:{number}: {category}")
            print(f"  {safe_line.strip()}")
PY
