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

COPY --from=dependencies \
    /usr/local/app/node_modules ./node_modules

COPY --from=build \
    /usr/local/app/server.js ./server.js

COPY --from=build \
    /usr/local/app/package.json ./package.json

EXPOSE 3000

CMD ["node", "server.js"]

