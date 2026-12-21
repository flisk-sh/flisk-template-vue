# A real create-vue app: the scaffolder runs at build time, so this stays in step with it.
FROM node:25-alpine@sha256:bdf2cca6fe3dabd014ea60163eca3f0f7015fbd5c7ee1b0e9ccb4ced6eb02ef4
RUN mkdir -p /work && chown node:node /work
USER node

WORKDIR /work
RUN npm create vue@3.24.0 app -- --default
WORKDIR /work/app
RUN npm install --ignore-scripts
HEALTHCHECK --interval=10s --timeout=3s --start-period=10s --retries=3 CMD nc -z 127.0.0.1 ${PORT:-3000} || exit 1
# Vite must listen beyond loopback (--host) and on the port Flisk assigns.
CMD npx vite --host 0.0.0.0 --port ${PORT:-3000}
