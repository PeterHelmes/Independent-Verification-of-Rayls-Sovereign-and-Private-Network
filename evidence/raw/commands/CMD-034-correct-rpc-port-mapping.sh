#!/usr/bin/env bash
IMAGE="public.ecr.aws/w0k9o1t3/rayls-demo/rayls-privacy-axyl:latest"
NAME="rayls-experiment-01-dev"

docker rm -f "$NAME" 2>/dev/null

docker run -d \
  --name "$NAME" \
  --user 1101:1101 \
  --network independent-verification-of-rayls-sovereign-and-private-network_default \
  -p 127.0.0.1:8546:8545 \
  -v rayls-experiment-01-dev-data:/home/nonroot/data \
  -e RL_BLS_PASSPHRASE="[REDACTED]" \
  "$IMAGE" \
  /usr/local/bin/rayls dev \
  --instance 1 \
  --datadir /home/nonroot/data \
  --no-dashboard \
  --http \
  --http.addr 0.0.0.0 \
  --http.port 8545

sleep 5
printf '\n=== STATUS ===\n'
docker ps --filter "name=$NAME" --format '{{.Names}} {{.Status}}'
printf '\n=== RECENT LOG ===\n'
docker logs --tail 8 "$NAME"
