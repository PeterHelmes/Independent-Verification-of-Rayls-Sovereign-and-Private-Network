#!/usr/bin/env bash

IMAGE="public.ecr.aws/w0k9o1t3/rayls-demo/rayls-privacy-axyl:latest"
NAME="rayls-experiment-01-dev"
NETWORK="independent-verification-of-rayls-sovereign-and-private-network_default"

docker run -d \
  --name "$NAME" \
  --network "$NETWORK" \
  -p 127.0.0.1:8546:8546 \
  -v rayls-experiment-01-dev-data:/home/nonroot/data \
  -e RL_BLS_PASSPHRASE="[REDACTED]" \
  -e RAYLS_NETWORK=local \
  "$IMAGE" \
  /usr/local/bin/rayls dev \
  --instance 1 \
  --datadir /home/nonroot/data \
  --no-dashboard \
  --http.port 8546

sleep 8
printf '\n=== CONTAINER STATUS ===\n'
docker ps --filter "name=$NAME" --format '{{.Names}} {{.Status}}'
printf '\n=== INITIAL LOG ===\n'
docker logs --tail 12 "$NAME"
