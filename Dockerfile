FROM php:8.2-fpm-alpine

WORKDIR /var/www/html

RUN apk add --no-cache --virtual .build-deps \
    oniguruma-dev \
    libexif-dev \
    linux-headers \
    && \
    docker-php-ext-install pdo pdo_mysql mbstring exif pcntl bcmath sockets \
    && \
    apk del .build-deps

COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

EXPOSE 9000