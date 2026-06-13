# Use Nginx as the base image to serve static HTML content
FROM nginx:alpine

# Copy HTML and CSS files to Nginx web root
COPY amazon.html /usr/share/nginx/html/index.html
COPY amazon.css /usr/share/nginx/html/

# Expose port 80 for HTTP traffic
EXPOSE 80

# Start Nginx server
CMD ["nginx", "-g", "daemon off;"]
