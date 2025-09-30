# ---- Build stage ----
FROM node:24-alpine AS builder

WORKDIR /app_builder

# Install dependencies first to leverage caching
COPY package*.json ./
RUN npm ci

# Copy the rest of the application files
COPY . .

# Build the application
RUN npm run build

# ---- Production stage ----
FROM node:24-alpine

WORKDIR /app

# Copy only production dependencies
COPY --from=builder /app_builder/package*.json ./
RUN npm ci --production

# Copy built app and other necessary files
COPY --from=builder /app_builder/ts-build ./ts-build

# Expose app port
EXPOSE 3000

CMD ["npm", "start"]
