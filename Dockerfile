# Dockerfile - simple nginx to serve static files
FROM nginx:alpine

# Remove default nginx content
RUN rm -rf /usr/share/nginx/html/*

# Copy our files to nginx html dir
COPY hokben_stores_map.html /usr/share/nginx/html/index.html
COPY hokben_stores.csv /usr/share/nginx/html/hokben_stores.csv

# Expose port
EXPOSE 80

# Start nginx (default command in nginx image)
