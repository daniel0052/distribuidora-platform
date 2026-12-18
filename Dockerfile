# Imagem oficial do PHP 8.6 CLI: https://hub.docker.com/_/php
FROM php:8.6-cli

# unzip e git usados pelo Composer
RUN apt-get update \
 && apt-get install -y --no-install-recommends unzip git \
 && rm -rf /var/lib/apt/lists/*

# Composer 2 oficial: https://getcomposer.org/doc/00-intro.md#docker-image
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

WORKDIR /app
