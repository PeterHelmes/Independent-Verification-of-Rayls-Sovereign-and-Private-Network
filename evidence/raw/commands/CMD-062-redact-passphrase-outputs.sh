#!/usr/bin/env bash
mkdir -p .local-evidence/CMD-062-originals

python3 - <<'PY'
import re
from pathlib import Path

root = Path("evidence/raw/commands")
backup = Path(".local-evidence/CMD-062-originals")
targets = [
    "CMD-016-dev-account-keytool-inspection.txt",
    "CMD-048-compose-safety-check.txt",
    "CMD-056-compose-secret-review.txt",
]

pattern = re.compile(r'^(\s*RL_BLS_PASSPHRASE\s*=\s*).*$')

for name in targets:
    source = root / name
    original = source.read_text(errors="replace")
    (backup / name).write_text(original)

    redacted = []
    count = 0
    for line in original.splitlines(keepends=True):
        if pattern.match(line.rstrip("\r\n")):
            ending = "\n" if line.endswith("\n") else ""
            redacted.append("RL_BLS_PASSPHRASE=<REDACTED>" + ending)
            count += 1
        else:
            redacted.append(line)

    source.write_text("".join(redacted))
    print(f"{name}: redacted {count} assignment(s); original preserved locally")

PY

grep -qxF '.local-evidence/' .gitignore || printf '\n# Local-only unredacted evidence backups\n.local-evidence/\n' >> .gitignore

printf '\n%s\n' "=== REDACTION CHECK ==="
if grep -n 'RL_BLS_PASSPHRASE=.*[^D]$' \
  evidence/raw/commands/CMD-016-dev-account-keytool-inspection.txt \
  evidence/raw/commands/CMD-048-compose-safety-check.txt \
  evidence/raw/commands/CMD-056-compose-secret-review.txt; then
  echo "Review required: possible unredacted assignment remains."
else
  echo "No unredacted passphrase assignment detected."
fi
