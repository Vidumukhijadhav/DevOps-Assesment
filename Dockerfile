# Use a light version of Node
FROM node:18-alpine

# Create app directory
WORKDIR /usr/src/app

# Install dependencies
COPY package*.json ./
RUN npm install --production

# Bundle app source
COPY . .

# App binds to port 3000
EXPOSE 3000

# Start command
CMD [ "node", "app.js" ]