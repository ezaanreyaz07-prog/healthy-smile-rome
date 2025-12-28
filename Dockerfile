# Multi-stage Dockerfile for Healthy Smile in Rome
# Frontend + Backend combined

# Stage 1: Build Frontend
FROM node:20-alpine AS frontend-builder

WORKDIR /app

# Copy package files
COPY package.json ./
COPY package-lock.json* ./

# Install dependencies
RUN npm ci

# Copy source files
COPY . .

# Build frontend
RUN npm run build

# Stage 2: Build Backend
FROM node:20-alpine AS backend-builder

WORKDIR /app/backend

# Copy backend package files
COPY backend/package.json ./
COPY backend/package-lock.json* ./

# Install dependencies
RUN npm ci

# Copy backend source
COPY backend/ ./

# Generate Prisma Client
RUN npx prisma generate

# Build TypeScript
RUN npm run build

# Stage 3: Production Runtime
FROM node:20-alpine

WORKDIR /app

# Install production dependencies for backend
COPY backend/package.json ./backend/
RUN cd backend && npm ci --only=production

# Copy Prisma files and generated client
COPY backend/schema.prisma ./backend/
COPY backend/prisma ./backend/prisma/ 2>/dev/null || true
COPY --from=backend-builder /app/backend/node_modules/.prisma ./backend/node_modules/.prisma

# Copy built backend
COPY --from=backend-builder /app/backend/dist ./backend/dist

# Copy built frontend
COPY --from=frontend-builder /app/dist ./dist

# Expose ports
EXPOSE 3001

# Set environment variables
ENV NODE_ENV=production
ENV PORT=3001

# Start backend server (serve frontend via backend in production or use separate service)
CMD ["node", "backend/dist/server.js"]

