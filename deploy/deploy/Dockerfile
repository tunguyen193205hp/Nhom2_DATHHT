FROM node:22-bookworm AS deps
WORKDIR /app/backend
COPY backend/package*.json ./
RUN npm ci --omit=dev --no-audit --no-fund
FROM node:22-bookworm-slim
ENV NODE_ENV=production
WORKDIR /app/backend
COPY --from=deps /app/backend/node_modules ./node_modules
COPY backend/src ./src
COPY backend/demo.sql backend/online.cjs ./
COPY frontend /app/frontend
USER node
CMD ["node","online.cjs"]
