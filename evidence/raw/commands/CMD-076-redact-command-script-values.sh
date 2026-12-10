#!/usr/bin/env bash
python3 - <<'PY'
from pathlib import Path

names = [
    "CMD-025-start-dev-node.sh",
    "CMD-027-retry-dev-node.sh",
    "CMD-033-enable-dev-http-rpc.sh",
    "CMD-034-correct-rpc-port-mapping.sh",
]

token = "RL_BLS_PASSPHRASE" + "=" + "local"
replacement = 'RL_BLS_PASSPHRASE="[REDACTED]"'

for name in names:
    p = Path("evidence/raw/commands") / name
    original = p.read_text()
    count = original.count(token)
    if count != 1:
        raise SystemExit(f"STOP: {name} expected one match, found {count}")
    p.write_text(original.replace(token, replacement))

print("Redacted exactly one assignment in each of four scripts.")
PY
