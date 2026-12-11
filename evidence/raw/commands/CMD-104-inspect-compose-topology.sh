#!/usr/bin/env bash

printf '%s\n' "=== COMPOSE TOPOLOGY ==="
python3 - <<'PY'
from pathlib import Path

p = Path("docker-compose.yaml")
if not p.exists():
    print("docker-compose.yaml not found")
else:
    for number, line in enumerate(p.read_text().splitlines(), 1):
        stripped = line.strip()
        indent = len(line) - len(line.lstrip())
        if (
            indent == 0 and stripped.startswith(("name:", "services:", "networks:", "volumes:"))
            or indent == 2 and stripped.endswith(":")
            or any(stripped.startswith(key) for key in (
                "image:", "container_name:", "ports:", "volumes:", "networks:"
            ))
            or indent >= 6 and stripped.startswith("-")
        ):
            print(f"{number}: {line}")
PY

printf '\n%s\n' "=== REPOSITORY STATUS ==="
git status --short
