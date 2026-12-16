#!/bin/sh
set -eu

jars() {
  find /app -maxdepth 1 -name '*.jar' -type f
}

if [ -z "$(jars)" ]; then
  echo "Waiting for a jar in /app"

  while [ -z "$(jars)" ]; do
    sleep 5
  done
fi

if [ "$(jars | wc -l)" -gt 1 ]; then
  echo "/app holds more than one jar; keep only the bot's jar there" >&2
  exit 1
fi

exec java ${JAVA_OPTS:-} -jar "$(jars)"
