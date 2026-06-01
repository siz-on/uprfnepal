#!/bin/bash
trap '' SIGHUP SIGTERM SIGINT
npx next start -p 3000 -H 0.0.0.0 &
SERVER_PID=$!

# Keepalive loop
while true; do
  sleep 5
  if ! kill -0 $SERVER_PID 2>/dev/null; then
    # Server died, restart it
    npx next start -p 3000 -H 0.0.0.0 &
    SERVER_PID=$!
  fi
done
