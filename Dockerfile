FROM php:8.6-cli-alpine AS build
WORKDIR /src
COPY index.php functions.php ./
COPY css/ css/
# A PHP warning fails the build instead of ending up in the page
RUN php -d display_errors=stderr index.php > index.html 2> errors && [ ! -s errors ] || { cat errors; exit 1; }

FROM nginx/nginx-unprivileged:1.31.10-alpine-slim
COPY --from=build /src/index.html /usr/share/nginx/html/index.html
COPY css/ /usr/share/nginx/html/css/
COPY js/ /usr/share/nginx/html/js/
COPY favicon.ico icon.svg apple-touch-icon.png site.webmanifest icon-192.png icon-512.png icon-maskable-512.png /usr/share/nginx/html/
COPY nginx.conf /etc/nginx/conf.d/default.conf
EXPOSE 8080
