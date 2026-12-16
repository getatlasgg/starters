FROM eclipse-temurin:25-jre-alpine

ENV HOME=/tmp
WORKDIR /app
COPY --chmod=755 start.sh /usr/local/bin/start
ENTRYPOINT ["/usr/local/bin/start"]
