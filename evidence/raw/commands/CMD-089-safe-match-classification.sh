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

for path in sorted(root.iterdir()):
    if not path.is_file() or path.suffix not in {".sh", ".txt", ".log"}:
        continue
    if path.name.startswith("CMD-089-"):
        continue

    for number, line in enumerate(path.read_text(errors="replace").splitlines(), 1):
        for match in pattern.finditer(line):
            rhs = match.group("rhs").strip("\"'")
            status = "PLACEHOLDER" if "[REDACTED]" in rhs or "[VALUE MASKED]" in rhs else "REQUIRES REVIEW"
            safe = line[:match.start()] + token + "=[VALUE HIDDEN]" + line[match.end():]
            print(f"{path.name}:{number}: {status}")
            print(f"  {safe.strip()}")
PY
