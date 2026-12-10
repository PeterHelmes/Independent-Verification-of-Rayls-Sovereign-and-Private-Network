#!/usr/bin/env bash
python3 - <<'PY'
from pathlib import Path

p = Path("evidence/raw/commands/CMD-075-inspect-assignment-context.sh")
p.write_text('''#!/usr/bin/env bash
python3 - <<'PYINNER'
from pathlib import Path

names = [
    "CMD-025-start-dev-node.sh",
    "CMD-027-retry-dev-node.sh",
    "CMD-033-enable-dev-http-rpc.sh",
    "CMD-034-correct-rpc-port-mapping.sh",
]

token = "RL_BLS_PASSPHRASE" + "=" + "local"
replacement = "RL_BLS_PASSPHRASE=[REDACTED]"

for name in names:
    p = Path("evidence/raw/commands") / name
    print(f"\\\\n=== {name} ===")
    lines = p.read_text(errors="replace").splitlines()
    for i, line in enumerate(lines):
        if token in line:
            start, end = max(0, i - 2), min(len(lines), i + 3)
            for j in range(start, end):
                safe = lines[j].replace(token, replacement)
                print(f"{j + 1}: {safe}")
PYINNER
''')
print("Rewrote CMD-075 without embedding the complete sensitive token.")
PY
