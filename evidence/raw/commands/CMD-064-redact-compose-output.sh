#!/usr/bin/env bash
python3 - <<'PY'
import re
from pathlib import Path

path = Path("evidence/raw/commands/CMD-048-compose-safety-check.txt")
text = path.read_text(errors="replace")

pattern = re.compile(
    r'(?m)^(\s*(?:\d+(?::\d+)?:\s*)?(?:-\s*)?RL_BLS_PASSPHRASE\s*=\s*).*$'
)

text, count = pattern.subn(r'\1<REDACTED>', text)
path.write_text(text)

print(f"Assignments redacted: {count}")
print("Literal passphrase present:",
      bool(re.search(r'RL_BLS_PASSPHRASE\s*=\s*local\b', text)))
PY
