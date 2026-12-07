# Stage 1: Install production dependencies
FROM node:20-alpine AS builder

WORKDIR /usr/src/app

COPY app/package*.json ./
RUN npm ci --omit=dev

# Stage 2: Minimal runtime image with non-root user
FROM node:20-alpine AS runner

WORKDIR /usr/src/app

# Use the built-in non-root 'node' user provided by official Node images
COPY --from=builder /usr/src/app/node_modules ./node_modules
COPY app/index.js app/package.json ./

USER node

EXPOSE 3000

CMD ["node", "index.js"]