FROM node:26-alpine@sha256:5f34ae846dc28d3666d2929d94301a3cf79ca946c36f467525ee869dfb171e33
RUN mkdir -p /work/app && chown node:node /work/app
USER node
WORKDIR /work/app
COPY --chown=node:node package.json package-lock.json ./
RUN npm ci --ignore-scripts
# Only what the build needs, so no other file ends up in the image. A new folder needs its own line here.
COPY --chown=node:node env.d.ts index.html tsconfig.json tsconfig.app.json tsconfig.node.json vite.config.ts ./
COPY --chown=node:node public ./public
COPY --chown=node:node src ./src
RUN npm run build
ENV NODE_ENV=production
HEALTHCHECK --interval=10s --timeout=3s --start-period=10s --retries=3 CMD nc -z 127.0.0.1 ${PORT:-3000} || exit 1
# Serves dist/ beyond loopback (--host) and on the port Flisk assigns.
CMD npx vite preview --host 0.0.0.0 --port ${PORT:-3000}
