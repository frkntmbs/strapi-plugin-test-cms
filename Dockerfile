# syntax=docker/dockerfile:1

FROM node:22-bookworm-slim AS build

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    python3 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /opt/app

COPY package.json package-lock.json ./
RUN npm ci

COPY . .
ENV NODE_ENV=production
RUN npm run build && npm prune --omit=dev

FROM node:22-bookworm-slim AS runtime

RUN apt-get update && apt-get install -y --no-install-recommends \
    ffmpeg \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /opt/app

ENV NODE_ENV=production \
    HOST=0.0.0.0 \
    PORT=1337

COPY --from=build /opt/app ./

RUN mkdir -p public/uploads .tmp

EXPOSE 1337

CMD ["npm", "run", "start"]
