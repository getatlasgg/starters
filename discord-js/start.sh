#!/bin/sh
set -eu

if [ ! -f /app/package.json ]; then
  echo "Waiting for a project with package.json in /app"

  while [ ! -f /app/package.json ]; do
    sleep 5
  done
fi

if [ -f /app/package-lock.json ]; then
  npm ci --omit=dev --no-audit --no-fund
else
  npm install --omit=dev --no-audit --no-fund
fi

if node -e 'process.exit(require("/app/package.json").scripts?.start ? 0 : 1)'; then
  exec npm start --silent
fi

exec node .
