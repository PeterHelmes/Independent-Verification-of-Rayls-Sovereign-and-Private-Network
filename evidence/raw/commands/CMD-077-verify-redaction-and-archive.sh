#!/usr/bin/env bash
python3 - <<'PY'
from pathlib import Path
import re

root = Path("evidence/raw/commands")
files = sorted(p for p in root.iterdir() if p.is_file())
assignment = re.compile(
    r'^\s*(?:-\s*)?(?:-e\s+)?RL_BLS_PASSPHRASE\s*=\s*["\']?local["\']?\s*(?:\\)?\s*$'
)
leaks = []

for p in files:
    if p.suffix not in (".sh", ".txt", ".log"):
        continue
    try:
        lines = p.read_text(errors="replace").splitlines()
    except OSError:
        continue
    for number, line in enumerate(lines, 1):
        if assignment.match(line):
            leaks.append((p.name, number))

print("=== ACTIVE ASSIGNMENT SCAN ===")
if leaks:
    for name, number in leaks:
        print(f"MATCH: {name}:{number}")
else:
    print("PASS: no matching literal assignment found")

print("\n=== REDACTED SCRIPT CHECK ===")
names = [
    "CMD-025-start-dev-node.sh",
    "CMD-027-retry-dev-node.sh",
    "CMD-033-enable-dev-http-rpc.sh",
    "CMD-034-correct-rpc-port-mapping.sh",
]
for name in names:
    p = root / name
    content = p.read_text()
    print(f"{name}: {'PASS' if 'RL_BLS_PASSPHRASE=\"[REDACTED]\"' in content else 'CHECK'}")

print("\n=== ARCHIVE PAIR CHECK (CMD-008..076) ===")
bad = []
for n in range(8, 77):
    prefix = f"CMD-{n:03d}-"
    pair = [p for p in files if p.name.startswith(prefix)]
    scripts = [p for p in pair if p.suffix == ".sh"]
    outputs = [p for p in pair if p.suffix in (".txt", ".log")]
    if len(scripts) != 1 or len(outputs) < 1:
        bad.append((n, len(scripts), len(outputs)))
print(f"IDs checked: {69}; exceptions: {len(bad)}")
for n, scripts, outputs in bad:
    print(f"CMD-{n:03d}: scripts={scripts}, outputs={outputs}")

print("\n=== SHELL SYNTAX CHECK ===")
import subprocess
errors = []
for p in files:
    if p.suffix == ".sh":
        result = subprocess.run(["bash", "-n", str(p)], capture_output=True)
        if result.returncode:
            errors.append(p.name)
print(f"Scripts checked: {sum(p.suffix == '.sh' for p in files)}")
print(f"Syntax errors: {len(errors)}")
for name in errors:
    print(name)
PY
