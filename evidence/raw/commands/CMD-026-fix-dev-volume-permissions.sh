#!/usr/bin/env bash
IMAGE="public.ecr.aws/w0k9o1t3/rayls-demo/rayls-privacy-axyl:latest"

docker rm rayls-experiment-01-dev

docker run --rm --user 0:0 \
  -v rayls-experiment-01-dev-data:/home/nonroot/data \
  --entrypoint /bin/sh "$IMAGE" \
  -c 'chown -R 1101:1101 /home/nonroot/data'

docker run --rm --user 1101:1101 \
  -v rayls-experiment-01-dev-data:/home/nonroot/data \
  --entrypoint /bin/sh "$IMAGE" \
  -c 'test -w /home/nonroot/data && echo "Volume writable by UID 1101"'
