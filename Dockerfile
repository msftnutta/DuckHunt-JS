# -----------------------------------------------------------------------------
# Dockerfile for DuckHunt-JS Node.js Application
#
# This Dockerfile builds a Docker image for the DuckHunt-JS game using Node.js.
#
# Steps:
# 1. Uses the official Node.js 22 image as the base.
# 2. Sets the working directory to /usr/src/app.
# 3. Copies package.json and package-lock.json to leverage cached Docker layers.
# 4. Installs dependencies with npm (using --force to resolve conflicts).
# 5. Copies the rest of the application source code into the image.
# 6. Exposes port 80 for the application.
# 7. Sets the default command to start the app with 'npm start'.
#
# Usage:
#   docker build -t duckhunt-js .
#   docker run -p 80:80 duckhunt-js
# -----------------------------------------------------------------------------
FROM node:22

# Create app directory
WORKDIR /usr/src/app

# Install app dependencies
# A wildcard is used to ensure both package.json AND package-lock.json are copied
# where available (npm@5+)
COPY package*.json ./

RUN npm install --force
# If you are building your code for production
# RUN npm ci --only=production

# Bundle app source
COPY . .

EXPOSE 80
CMD ["npm", "start"]