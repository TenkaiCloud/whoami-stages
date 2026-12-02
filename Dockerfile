FROM node:24-alpine AS base

LABEL org.opencontainers.image.source="https://github.com/TenkaiCloud/whoami-stages"

WORKDIR /app
COPY index.js ./
ENV HOST=0.0.0.0 \
    PORT=8080
EXPOSE 8080
USER node
CMD ["node", "index.js"]

# The queue worker: a stage of its own, without the health check of the server.
FROM base AS worker
ENV FIXTURE_STAGE=worker

# The API, the last stage: what Docker builds without --target.
FROM base AS server
ENV FIXTURE_STAGE=server
HEALTHCHECK --interval=5s --timeout=3s --retries=3 CMD wget -qO- "http://127.0.0.1:$PORT/" || exit 1
