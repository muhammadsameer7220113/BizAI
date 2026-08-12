FROM node:20-bookworm-slim AS web
WORKDIR /web
COPY web/package.json web/package-lock.json ./
RUN npm ci
COPY web/ ./
RUN npm run build

FROM node:20-bookworm-slim
WORKDIR /app
RUN apt-get update \
  && apt-get install -y --no-install-recommends python3 make g++ \
  && rm -rf /var/lib/apt/lists/*

COPY backend/package.json backend/package-lock.json ./backend/
RUN cd backend && npm ci --omit=dev

COPY backend/ ./backend/
COPY --from=web /web/dist ./web/dist

ENV NODE_ENV=production
ENV PORT=8080
ENV DATABASE_PATH=./data/bizai.sqlite
ENV SEED_DEMO=true
EXPOSE 8080
WORKDIR /app/backend
CMD ["node", "src/server.js"]
