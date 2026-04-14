# Stage 1: Build the Flutter web app
FROM ghcr.io/cirruslabs/flutter:3.41.6 AS build

WORKDIR /app

# Copy dependency files first for caching
COPY pubspec.yaml pubspec.lock ./

# Get dependencies
RUN flutter pub get

# Copy the rest of the source
COPY . .

# Build the web release
RUN flutter build web --release

# Stage 2: Serve with Nginx
FROM nginx:alpine

# Copy the built web app to Nginx
COPY --from=build /app/build/web /usr/share/nginx/html

# Custom Nginx config for SPA routing
RUN echo 'server { \
    listen 80; \
    server_name localhost; \
    root /usr/share/nginx/html; \
    index index.html; \
    location / { \
        try_files $uri $uri/ /index.html; \
    } \
}' > /etc/nginx/conf.d/default.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
