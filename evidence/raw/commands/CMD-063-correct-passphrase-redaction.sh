#!/usr/bin/env bash
python3 - <<'PY'
import re
from pathlib import Path

root = Path("evidence/raw/commands")
targets = [
    "CMD-016-dev-account-keytool-inspection.txt",
    "CMD-048-compose-safety-check.txt",
    "CMD-056-compose-secret-review.txt",
]

pattern = re.compile(
    r'^(\s*(?:-\s*)?RL_BLS_PASSPHRASE\s*=\s*).*$'
)

for name in targets:
    path = root / name
    lines = path.read_text(errors="replace").splitlines(keepends=True)
    count = 0
    result = []

    for line in lines:
        ending = "\n" if line.endswith("\n") else ""
        content = line.rstrip("\r\n")
        if pattern.match(content):
            prefix = pattern.match(content).group(1)
            result.append(prefix + "<REDACTED>" + ending)
            count += 1
        else:
            result.append(line)

    path.write_text("".join(result))
    print(f"{name}: redacted {count} assignment(s)")

print("\n=== VALUE LEAK CHECK ===")
for name in targets:
    content = (root / name).read_text(errors="replace")
    leaked = bool(re.search(r'RL_BLS_PASSPHRASE\s*=\s*local\b', content))
    print(f"{name}: {'VALUE FOUND' if leaked else 'no literal passphrase found'}")
PY
