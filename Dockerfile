FROM php:8.4-apache-bookworm

RUN apt-get update && apt-get install -y \
      libicu-dev \
      libonig-dev \
      libpq-dev \
      unzip \
    && rm -r /var/lib/apt/lists/* \
    && docker-php-ext-install -j"$(nproc)" \
       intl \
       mbstring \
       pcntl \
       pdo_mysql \
       pdo_pgsql \
       pgsql \
       opcache


# Install Composer
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

ENV LARAVEL_HOME=/var/www/html

RUN usermod -u 1000 www-data && groupmod -g 1000 www-data

RUN sed -i -e "s/html/html\/public/g" /etc/apache2/sites-enabled/000-default.conf

RUN a2enmod rewrite

RUN chown -R www-data:www-data $LARAVEL_HOME