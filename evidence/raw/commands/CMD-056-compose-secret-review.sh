#!/usr/bin/env bash
python3 - <<'PY'
import re
from pathlib import Path

text = Path("docker-compose.yaml").read_text()
for line in text.splitlines():
    if re.search(r'^\s+-?\s*[A-Z][A-Z0-9_]*=', line):
        name, value = line.strip().lstrip("- ").split("=", 1)
        if any(k in name.lower() for k in ("pass", "secret", "token", "key", "url")):
            print(f"{name}=<REDACTED>")
        else:
            print(f"{name}={value}")
PY
