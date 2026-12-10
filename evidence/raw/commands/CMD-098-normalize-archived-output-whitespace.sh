#!/usr/bin/env bash
python3 - <<'PY'
from pathlib import Path

names = [
    "CMD-017-dev-and-key-generation-help.txt",
    "CMD-018-focused-signer-check.txt",
    "CMD-022-dev-chain-runtime.log",
    "CMD-022-start-isolated-dev-chain.txt",
    "CMD-024-docker-network.txt",
    "CMD-028-compare-rpc-endpoints.txt",
    "CMD-031-dev-rpc-flags.txt",
    "CMD-032-http-bind-options.txt",
    "CMD-038-dev-signer-options.txt",
    "CMD-040-install-foundry.txt",
    "CMD-047-resume-persistence-check.txt",
    "CMD-078-final-register-and-status-check.txt",
]

for name in names:
    path = Path("evidence/raw/commands") / name
    lines = path.read_text(errors="replace").splitlines()
    cleaned = [line.rstrip() for line in lines]
    while cleaned and not cleaned[-1]:
        cleaned.pop()
    path.write_text("\n".join(cleaned) + "\n")
    print(f"Normalized whitespace: {name}")

print(f"FILES NORMALIZED: {len(names)}")
PY
