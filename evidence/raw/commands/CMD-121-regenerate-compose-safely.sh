#!/usr/bin/env bash

cd /tmp/rayls-experiment-02 || exit 1

printf '%s\n' "=== VERIFY POSTGRES INIT PATH ==="
if [ -d docker-init/postgres-init.sh ]; then
    if [ -n "$(find docker-init/postgres-init.sh -mindepth 1 -maxdepth 1 -print -quit)" ]; then
        echo "Unexpected contents in path; aborting."
        exit 1
    fi
    rmdir docker-init/postgres-init.sh || exit 1
elif [ -e docker-init/postgres-init.sh ]; then
    echo "Path is not the expected empty directory; aborting."
    exit 1
fi

echo
printf '%s\n' "=== BLOCK DOCKER DAEMON ACCESS ==="
export DOCKER_HOST=unix:///tmp/rayls-recovery-disabled.sock

if docker info >/dev/null 2>&1; then
    echo "Docker is still reachable; aborting for safety."
    exit 1
fi
echo "Docker daemon access is blocked for this invocation."

echo
printf '%s\n' "=== REGENERATE ORIGINAL EXPERIMENT 2 FILES ==="
rayls init --full --members 2 --no-blockscout --no-pull
INIT_STATUS=$?
echo "Rayls init exit status: $INIT_STATUS"

echo
printf '%s\n' "=== VERIFY REGENERATED FILES ==="
if [ -f docker-compose.yaml ] && [ -f docker-init/postgres-init.sh ]; then
    ls -l docker-compose.yaml docker-init/postgres-init.sh
    sha256sum docker-compose.yaml docker-init/postgres-init.sh
    echo "Both generated files exist."
else
    echo "One or more generated files are missing."
    exit 1
fi
