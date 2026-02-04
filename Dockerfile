FROM node:20-slim

WORKDIR /app

# Install basic development tools
RUN apt-get update && apt-get install -y \
    git \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Copy package files
COPY package*.json ./

# Install dependencies
RUN npm ci

# Copy the rest of the application
COPY . .

# Expose the default Vite dev server port
EXPOSE 5173

# Start with an interactive shell instead of running the app
CMD ["/bin/bash"]