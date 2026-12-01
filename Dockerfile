# react-scripts 3.4.1 uses webpack 4, which fails on Node 17+ (OpenSSL 3).
FROM node:16-bullseye

WORKDIR /app

# Pre-create node_modules owned by the `node` user (uid 1000), so the named
# volume mounted there inherits that ownership instead of root.
RUN mkdir -p /app/node_modules && chown -R node:node /app

USER node
