#!/usr/bin/env bash
python3 - <<'PY'
from pathlib import Path
import re

root = Path("evidence/raw/commands")
files = sorted(
    p for p in root.iterdir()
    if p.is_file() and re.match(r"CMD-\d{3}-", p.name)
)
ids = {}
for p in files:
    n = re.match(r"CMD-(\d{3})-", p.name).group(1)
    ids.setdefault(n, []).append(p.name)

print(f"Command archive files: {len(files)}")
print(f"Command IDs represented: {len(ids)}")
for n, names in ids.items():
    if len(names) != 2:
        print(f"PAIR COUNT {n}: {len(names)} file(s): {', '.join(names)}")

print("Unexpected command IDs (expected 008-073):")
for n in sorted(ids):
    if not 8 <= int(n) <= 73:
        print(f"  {n}: {', '.join(ids[n])}")

patterns = {
    "unredacted_BLS_assignment": re.compile(
        r"RL_BLS_PASSPHRASE\s*[:=]\s*(?!<REDACTED>|REDACTED)[^\s,;]+"
    ),
    "private_key_hex": re.compile(
        r"(?i)(?:private[_ -]?key|secret[_ -]?key)\s*[:=]\s*[\"']?0x[a-f0-9]{64}"
    ),
    "api_or_bearer_credential": re.compile(
        r"(?i)(?:api[_ -]?key|access[_ -]?token|bearer)\s*[:=]\s*\S+"
    ),
    "RPC_URL_assignment": re.compile(
        r"(?i)(?:FRPC_URL|VC_RPC_URL)\s*=\s*https?://\S+"
    ),
}
print("Sensitive-pattern scan (filename and category only):")
found = 0
for p in files:
    content = p.read_text(errors="replace")
    for label, pattern in patterns.items():
        for match in pattern.finditer(content):
            found += 1
            line = content.count("\n", 0, match.start()) + 1
            print(f"  {p.name}:{line}: {label}")
if not found:
    print("  No matches.")
PY
