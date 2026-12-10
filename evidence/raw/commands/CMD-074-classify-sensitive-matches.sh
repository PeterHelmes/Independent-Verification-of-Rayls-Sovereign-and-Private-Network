#!/usr/bin/env bash
python3 - <<'PY'
from pathlib import Path

names = [
    "CMD-025-start-dev-node.sh",
    "CMD-027-retry-dev-node.sh",
    "CMD-033-enable-dev-http-rpc.sh",
    "CMD-034-correct-rpc-port-mapping.sh",
    "CMD-062-redact-passphrase-outputs.sh",
]

token = "RL_BLS_PASSPHRASE" + "=" + "local"

for name in names:
    p = Path("evidence/raw/commands") / name
    print(f"\n{name}")
    if not p.exists():
        print("  FILE NOT FOUND")
        continue
    for number, line in enumerate(p.read_text(errors="replace").splitlines(), 1):
        if token in line:
            if line.lstrip().startswith("#") or "re.compile" in line or "pattern" in line.lower():
                category = "literal token in comment/pattern logic"
            else:
                category = "literal token in executable line — review required"
            print(f"  line {number}: {category}")
        elif "RL_BLS_PASSPHRASE" in line:
            print(f"  line {number}: variable/reference only")
PY
