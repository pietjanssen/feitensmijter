# Node 26 is the active LTS line.
FROM node:26-bookworm

WORKDIR /app

# Pre-create the directories that get named volumes, owned by the `node` user
# (uid 1000), so the volumes inherit that ownership instead of root.
# /home/node/.config holds the Firebase CLI login.
RUN mkdir -p /app/node_modules /home/node/.config \
    && chown -R node:node /app /home/node/.config

USER node
