FROM node:22-alpine AS base

# Set working directory
WORKDIR /app

# Install dependencies
COPY package.json package-lock.json* ./ 
RUN npm install

# Build stage 
FROM base AS builder 

COPY . .

RUN npm run build 

FROM node:20-alpine AS production 

WORKDIR /app

ENV NODE_ENV production

# Create non-root user for security
RUN addgroup --system --gid 1001 nodejs
RUN adduser --system --uid 1001 nextjs

# Copy necessary files from builder
COPY --from=builder /app/public ./public
COPY --from=builder --chown=nextjs:nodejs /app/.next/standalone ./
COPY --from=builder --chown=nextjs:nodejs /app/.next/static ./.next/static

# Use non-root user
USER nextjs

# Expose the port the app runs on
EXPOSE 3000

# Set the environment variables
ENV PORT 3000

# Command to run the application
CMD ["node", "server.js"]

