# Dockerfile
FROM node:20-slim AS base
WORKDIR /app

# Dependencies
COPY package.json package-lock.json* ./
RUN npm install

# Development/Build stage
COPY . .
EXPOSE 3000

# Start command for development
CMD ["npm", "run", "dev"]