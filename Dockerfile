# Use official Node.js image
FROM node:22-alpine

WORKDIR /app

# Copy package files first for better Docker layer caching
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy project files
COPY . .

# Build Tailwind CSS
RUN npx tailwindcss -i ./scr/input.css -o ./dist/output.css

# Install lightweight web server
RUN npm install -g serve

# Serve the project
CMD ["serve", "-s", "."]
