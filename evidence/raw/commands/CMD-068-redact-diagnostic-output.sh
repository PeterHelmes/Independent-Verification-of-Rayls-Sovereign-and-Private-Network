#!/usr/bin/env bash
python3 - <<'PY'
import re
from pathlib import Path

p = Path("evidence/raw/commands/CMD-062-redact-passphrase-outputs.txt")
text = p.read_text(errors="replace")

pattern = re.compile(
    r'(?m)^(.+RL_BLS_PASSPHRASE\s*=\s*).*$'
)
text, count = pattern.subn(r'\1<REDACTED>', text)
p.write_text(text)

print(f"Diagnostic lines redacted: {count}")
print("Literal passphrase remains:",
      bool(re.search(r'RL_BLS_PASSPHRASE\s*=\s*local\b', text)))
PY
