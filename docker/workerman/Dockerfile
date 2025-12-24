FROM php:8.1-cli-alpine

RUN apk add --no-cache \
    tzdata \
    libzip-dev \
    oniguruma-dev \
    $PHPIZE_DEPS \
  && docker-php-ext-install -j"$(nproc)" \
    pdo_mysql \
    mysqli \
    mbstring \
    pcntl \
    posix \
    sockets \
  && apk del --no-cache $PHPIZE_DEPS

COPY docker/php/conf.d/99-custom.ini /usr/local/etc/php/conf.d/99-custom.ini

WORKDIR /var/www


