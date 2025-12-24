FROM php:8.0-fpm-alpine

RUN apk add --no-cache \
    git \
    unzip \
    tzdata \
    libzip-dev \
    oniguruma-dev \
    freetype-dev \
    libjpeg-turbo-dev \
    libpng-dev \
    $PHPIZE_DEPS \
  && docker-php-ext-configure gd --with-freetype --with-jpeg \
  && docker-php-ext-install -j"$(nproc)" \
    pdo_mysql \
    mysqli \
    mbstring \
    zip \
    gd \
    pcntl \
    posix \
    sockets \
  && apk del --no-cache $PHPIZE_DEPS

# composer (optional, handy for later)
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

COPY docker/php/conf.d/99-custom.ini /usr/local/etc/php/conf.d/99-custom.ini

WORKDIR /var/www


