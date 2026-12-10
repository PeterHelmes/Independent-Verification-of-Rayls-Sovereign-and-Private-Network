#!/usr/bin/env bash
python3 - <<'PY'
import re
from pathlib import Path

files = [
    "CMD-016-dev-account-keytool-inspection.txt",
    "CMD-017-dev-and-key-generation-help.txt",
    "CMD-038-dev-signer-options.txt",
    "CMD-048-compose-safety-check.txt",
    "CMD-056-compose-secret-review.txt",
]

pattern = re.compile(
    r'(FRPC_URL|VC_RPC_URL|PRIVATE_KEY|MNEMONIC|PASSPHRASE|TOKEN)\s*([=:])',
    re.I
)

for name in files:
    p = Path("evidence/raw/commands") / name
    print(f"\n{name}")
    if not p.exists():
        print("MISSING")
        continue
    found = False
    for line in p.read_text(errors="replace").splitlines():
        match = pattern.search(line)
        if match:
            print(f"{match.group(1)}{match.group(2)}<VALUE MASKED>")
            found = True
    if not found:
        print("No assignment detected; matches may be help text.")
PY
