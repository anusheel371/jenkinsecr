FROM node:22-slim AS dependencies

WORKDIR /usr/local/app

COPY package.json package-lock.json ./

RUN npm ci --omit=dev


FROM node:22-slim AS build

WORKDIR /usr/local/app

COPY package.json package-lock.json ./

RUN npm ci

COPY server.js ./



FROM node:22-slim AS final

WORKDIR /usr/local/app

ENV NODE_ENV=production

RUN groupadd --system appgroup && \
    useradd --system --gid appgroup --create-home appuser

COPY --from=dependencies --chown=appuser:appgroup \
    /usr/local/app/node_modules ./node_modules

COPY --from=build --chown=appuser:appgroup \
    /usr/local/app/server.js ./server.js

COPY --chown=appuser:appgroup package.json ./

USER appuser

EXPOSE 3000

CMD ["node", "server.js"]

