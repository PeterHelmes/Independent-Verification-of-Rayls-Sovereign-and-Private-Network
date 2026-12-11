#!/usr/bin/env bash

cd /tmp/rayls-experiment-02 || exit 1

printf '%s\n' "=== CONTRACTS CONTAINER ENVIRONMENT KEYS ==="
docker inspect rayls-experiment-02-contracts-1 | python3 -c '
import json, sys
data = json.load(sys.stdin)[0]
keys = sorted(x.split("=", 1)[0] for x in data["Config"].get("Env", []))
for key in keys:
    if "PUBLIC_CHAIN" in key or "CHAIN_ID" in key:
        print(key)
'

printf '\n%s\n' "=== COMPOSE CONFIGURATION ENVIRONMENT KEYS ==="
docker compose config --format json 2>/dev/null | python3 -c '
import json, sys
data = json.load(sys.stdin)
for service, config in sorted(data.get("services", {}).items()):
    if service == "contracts":
        print("Service:", service)
        for key in sorted(config.get("environment", {})):
            if "PUBLIC_CHAIN" in key or "CHAIN_ID" in key:
                print(key)
'
