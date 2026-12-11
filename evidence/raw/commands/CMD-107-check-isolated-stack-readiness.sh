#!/usr/bin/env bash

printf '%s\n' "=== PROPOSED EXPERIMENT DIRECTORY ==="
printf '%s\n' "/tmp/rayls-experiment-02"
if [ -e /tmp/rayls-experiment-02/docker-compose.yaml ]; then
  echo "Compose file already exists — do not initialize yet"
else
  echo "No existing Compose file"
fi

printf '\n%s\n' "=== AVAILABLE DISK ==="
df -h / /tmp

printf '\n%s\n' "=== AVAILABLE MEMORY ==="
free -h

printf '\n%s\n' "=== RELEVANT PORT AVAILABILITY ==="
for port in 8545 8546 3445 9000 9001 8080 8081 8090 8091 9100 3003 8181; do
  if python3 -c "import socket; s=socket.socket(); s.settimeout(1); s.connect(('127.0.0.1',$port)); s.close()" 2>/dev/null; then
    echo "$port: IN USE"
  else
    echo "$port: available"
  fi
done
