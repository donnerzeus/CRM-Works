FROM php:8.3-apache

ENV COMPOSER_ALLOW_SUPERUSER=1

RUN apt-get update && apt-get install -y \
    git \
    unzip \
    zip \
    libicu-dev \
    libonig-dev \
    libpng-dev \
    libjpeg62-turbo-dev \
    libfreetype6-dev \
    libzip-dev \
    libxml2-dev \
 && docker-php-ext-configure gd --with-freetype --with-jpeg \
 && docker-php-ext-install -j"$(nproc)" gd intl mysqli zip mbstring soap \
 && a2enmod rewrite headers expires \
 && sed -ri 's!/var/www/html!/var/www/html!g' /etc/apache2/sites-available/*.conf \
 && sed -ri '/<Directory \/var\/www\/>/,/<\/Directory>/ s/AllowOverride None/AllowOverride All/' /etc/apache2/apache2.conf \
 && echo 'ServerName localhost' > /etc/apache2/conf-available/servername.conf \
 && a2enconf servername \
 && rm -rf /var/lib/apt/lists/*

COPY --from=composer:2 /usr/bin/composer /usr/bin/composer
COPY docker/bootstrap.sh /usr/local/bin/bootstrap-suitecrm

RUN chmod +x /usr/local/bin/bootstrap-suitecrm

WORKDIR /var/www/html

ENTRYPOINT ["/usr/local/bin/bootstrap-suitecrm"]
CMD ["apache2-foreground"]
