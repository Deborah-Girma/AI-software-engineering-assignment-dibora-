# Use official Node image
FROM node:20-alpine

# Set working directory
WORKDIR /app

# Copy package.json only
COPY package.json ./

# Install dependencies
RUN npm install

# Copy source and tests
COPY src/ ./src
COPY tests/ ./tests
COPY jest.config.js ./

# Run tests by default
CMD ["npm", "test"]