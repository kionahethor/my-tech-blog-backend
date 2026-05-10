# Use the official Node 18 image
FROM node:18

# Set the working directory inside the container
WORKDIR /app

# Copy package files
COPY package*.json ./

# Install the dependencies
RUN npm install

# Copy the rest of your Strapi files
COPY . .

# Build the Strapi admin panel
RUN npm run build

# Expose Strapi's default port
EXPOSE 1337

# Start the Strapi server
CMD ["npm", "run", "start"]