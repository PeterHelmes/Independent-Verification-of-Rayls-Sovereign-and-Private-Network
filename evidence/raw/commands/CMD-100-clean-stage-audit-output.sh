#!/usr/bin/env bash
python3 - <<'PY'
from pathlib import Path

p = Path("evidence/raw/commands/CMD-097-stage-reviewed-evidence.txt")
lines = [line.rstrip() for line in p.read_text(errors="replace").splitlines()]
while lines and not lines[-1]:
    lines.pop()
p.write_text("\n".join(lines) + "\n")
print("CMD-097 output whitespace normalized.")
PY

git add evidence/raw/commands/CMD-097-stage-reviewed-evidence.txt \
  evidence/raw/commands/CMD-099-refresh-stage-and-check.sh \
  evidence/raw/commands/CMD-100-clean-stage-audit-output.sh

git diff --cached --check >/dev/null 2>&1
printf 'CACHED CHECK EXIT: %s\n' "$?"
git diff --cached --check 2>&1 | head -20
