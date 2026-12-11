#!/usr/bin/env bash

printf '%s\n' "=== ORIGINAL NODE RPC BASELINE ==="
python3 - <<'PY'
import json
import urllib.request

url = "http://127.0.0.1:8545"
for method in ("eth_chainId", "eth_blockNumber"):
    payload = json.dumps({
        "jsonrpc": "2.0", "method": method, "params": [], "id": 1
    }).encode()
    request = urllib.request.Request(
        url, data=payload, headers={"Content-Type": "application/json"}
    )
    try:
        with urllib.request.urlopen(request, timeout=5) as response:
            print(f"{method}: {json.load(response).get('result')}")
    except Exception as error:
        print(f"{method}: ERROR: {error}")
PY

printf '\n%s\n' "=== ORIGINAL CONTAINER AND VOLUME MOUNT ==="
docker inspect --format \
  'Container={{.Name}} ID={{.Id}} Status={{.State.Status}}{{range .Mounts}}{{printf "\nMount: %s -> %s (type=%s)" .Name .Destination .Type}}{{end}}' \
  independent-verification-of-rayls-sovereign-and-private-network-privacy-node-a-1

printf '\n%s\n' "=== PERSISTENT VOLUME DETAILS ==="
docker volume inspect independent-verification-of-rayls-sovereign-and-private-network_privacy-node-a-data 2>&1
