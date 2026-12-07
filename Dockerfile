# Stage 1: Install production dependencies
FROM node:22-alpine AS builder

WORKDIR /usr/src/app

COPY package*.json ./
RUN npm ci --omit=dev

# Stage 2: Minimal runtime image with non-root user
FROM node:22-alpine AS runner

WORKDIR /usr/src/app

COPY --from=builder /usr/src/app/node_modules ./node_modules
COPY index.js package.json ./

USER node

EXPOSE 3000

CMD ["node", "index.js"]
