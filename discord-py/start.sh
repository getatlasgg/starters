#!/bin/sh
set -eu

if [ ! -f /app/main.py ]; then
  echo "Waiting for a project with main.py in /app"

  while [ ! -f /app/main.py ]; do
    sleep 5
  done
fi

if [ ! -x /app/.venv/bin/python ]; then
  python -m venv /app/.venv
fi

if [ -f /app/requirements.txt ]; then
  /app/.venv/bin/pip install --quiet -r /app/requirements.txt
fi

exec /app/.venv/bin/python /app/main.py
