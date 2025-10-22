# Use official Nginx image
FROM nginx:latest

# Replace the default Nginx index page with our message
RUN echo '<h1> Hng13 Stage 1 Automted deployment script</h1>' > /usr/share/nginx/html/index.html

EXPOSE 80
