FROM node:26-alpine

ENV HOME=/tmp NODE_ENV=production npm_config_cache=/tmp/npm npm_config_update_notifier=false
WORKDIR /app
COPY --chmod=755 start.sh /usr/local/bin/start
ENTRYPOINT ["/usr/local/bin/start"]
