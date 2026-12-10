#!/usr/bin/env bash
umask 077
DATA="$HOME/.rayls-dev-instance-1"
LOG="$PWD/evidence/raw/commands/CMD-022-dev-chain-runtime.log"

printf '\n=== START RAYLS DEV INSTANCE 1 ===\n'
nohup "$HOME/.local/bin/rayls" dev \
  --instance 1 \
  --datadir "$DATA" \
  --no-dashboard > "$LOG" 2>&1 &
PID=$!
echo "$PID" > "$HOME/.rayls-dev-instance-1.pid"
sleep 8

if kill -0 "$PID" 2>/dev/null; then
  echo "Process: running (PID $PID)"
else
  echo "Process: exited; inspect runtime log"
fi

printf '\n=== INITIAL LOG ===\n'
tail -12 "$LOG"
