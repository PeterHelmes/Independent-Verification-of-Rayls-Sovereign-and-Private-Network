#!/usr/bin/env bash
python3 - <<'PY'
from pathlib import Path

for name in ["evidence/command-log.md", "evidence/session-log.md"]:
    p = Path(name)
    lines = p.read_text(errors="replace").splitlines()
    print(f"\n=== {name}: final 18 lines ===")
    for number, line in enumerate(lines[-18:], len(lines) - min(18, len(lines)) + 1):
        print(f"{number}: {line}")
    suspicious = [
        (i, line) for i, line in enumerate(lines, 1)
        if "tee evidence/raw/commands/" in line
        or "CMD-071-update-evidence-registers.txtdate" in line
    ]
    print(f"Potential paste-corruption markers: {len(suspicious)}")
    for i, _ in suspicious:
        print(f"  line {i}: marker found")

print("\n=== EXPERIMENT 01 END ===")
lines = Path("experiments/01-evm-execution.md").read_text().splitlines()
for number, line in enumerate(lines[-12:], len(lines) - min(12, len(lines)) + 1):
    print(f"{number}: {line}")
PY

printf '\n%s\n' "=== GIT STATUS SUMMARY ==="
git status --short | awk '
  /^\?\?/ {untracked++; next}
  {modified++}
  END {printf "Untracked entries: %d\nModified tracked entries: %d\n", untracked, modified}
'
printf '\n%s\n' "=== WHITESPACE CHECK ==="
git diff --check && echo "PASS"
