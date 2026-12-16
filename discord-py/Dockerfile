FROM python:3.14-slim

ENV HOME=/tmp PIP_CACHE_DIR=/tmp/pip PIP_DISABLE_PIP_VERSION_CHECK=1 PYTHONUNBUFFERED=1
WORKDIR /app
COPY --chmod=755 start.sh /usr/local/bin/start
ENTRYPOINT ["/usr/local/bin/start"]
