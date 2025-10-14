# -------- Stage 1: Build --------
FROM node:18 AS builder

WORKDIR /build

# Copy dependency files and install dependencies
COPY package.json package-lock.json ./
RUN npm install

# Copy the source code and TypeScript config
COPY src/ ./src
COPY tsconfig.json ./

# Build the TypeScript project
RUN npm run build


# -------- Stage 2: Run --------
FROM node:18 AS runner

WORKDIR /app

# Copy only necessary files from the builder
COPY --from=builder /build/package.json ./
COPY --from=builder /build/node_modules ./node_modules
COPY --from=builder /build/dist ./dist

# Set environment variable (optional)
ENV NODE_ENV=production

# Expose port (commonly 3000)
EXPOSE 8000

# Start the app
CMD ["npm", "start"]
