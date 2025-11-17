# Use official Node image
FROM node:18-alpine

# Set working directory
WORKDIR /app

# Copy package.json first (better caching)
COPY package*.json ./

# Install dependencies
RUN npm install --silent

# Copy all source code
COPY . .

# Expose the port your app runs on
EXPOSE 3000

# Start the frontend (adjust if your script name differs)
CMD ["npm", "start"]
