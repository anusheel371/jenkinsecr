FROM node:22.9.0 AS base

WORKDIR /usr/src/app

COPY package*.json ./
    
RUN npm install

COPY . .

FROM base as linter

WORKDIR /usr/src/app

RUN npm run lint

FROM linter as builder

WORKDIR /usr/src/app

RUN npm run build

FROM node:22.9.0-alpine3.19

WORKDIR /usr/src/app

COPY package*.json ./

RUN npm install --only=production

COPY --from=builder /usr/src/app/dist ./

EXPOSE 3000

ENTRYPOINT ["node", "./server.js"]
