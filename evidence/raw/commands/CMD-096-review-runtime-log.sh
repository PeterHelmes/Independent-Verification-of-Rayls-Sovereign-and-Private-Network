#!/usr/bin/env bash
python3 - <<'PY'
from pathlib import Path
import re

p = Path("evidence/raw/commands/CMD-022-dev-chain-runtime.log")
if not p.exists():
    print("RUNTIME LOG: NOT FOUND")
    raise SystemExit(1)

data = p.read_text(errors="replace")
patterns = {
    "credential-like assignments": re.compile(r"(?i)(password|passphrase|private[_ -]?key|secret)\s*[:=]"),
    "RPC URL with embedded credentials": re.compile(r"https?://[^/\s:@]+:[^/\s@]+@"),
    "environment-file references": re.compile(r"(?i)(\.env|credentials\.ya?ml|credentials\.json)"),
}
print(f"File size: {p.stat().st_size} bytes")
print(f"Line count: {len(data.splitlines())}")
for label, pattern in patterns.items():
    print(f"{label}: {len(pattern.findall(data))} match(es)")
PY
