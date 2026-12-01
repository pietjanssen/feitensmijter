# Node 26 is the active LTS line.
FROM node:26-bookworm

WORKDIR /app

# Pre-create node_modules owned by the `node` user (uid 1000), so the named
# volume mounted there inherits that ownership instead of root.
RUN mkdir -p /app/node_modules && chown -R node:node /app

USER node
