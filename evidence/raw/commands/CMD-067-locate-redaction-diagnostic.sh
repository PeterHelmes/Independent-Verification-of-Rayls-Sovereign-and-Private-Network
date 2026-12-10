#!/usr/bin/env bash
python3 - <<'PY'
import re
from pathlib import Path

p = Path("evidence/raw/commands/CMD-062-redact-passphrase-outputs.txt")
for number, line in enumerate(p.read_text(errors="replace").splitlines(), 1):
    if re.search(r'RL_BLS_PASSPHRASE', line, re.I):
        line = re.sub(
            r'(RL_BLS_PASSPHRASE\s*=\s*).*',
            r'\1<REDACTED>',
            line,
            flags=re.I
        )
        print(f"line {number}: {line}")
PY
