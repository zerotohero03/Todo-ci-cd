
FROM node:20-alpine

# Working directory inside the container
WORKDIR /app

# Copy only dependency manifests first
COPY package*.json ./

# Install dependencies — this layer is cached and skipped
# on rebuilds unless package.json/packcat Dockerfileage-lock.json change
RUN npm install --production

# Now copy the rest of the app code
COPY . .

# Document the port the app listens on
EXPOSE 8000

# Start the app
CMD ["node", "app.js"]
