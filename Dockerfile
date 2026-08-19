FROM php:8.2-fpm
RUN apt-get update && apt-get install -y git unzip libzip-dev libpng-dev libonig-dev libxml2-dev && docker-php-ext-install pdo_mysql mbstring exif pcntl bcmath gd zip
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer
WORKDIR /var/www
COPY app/ /var/www/
RUN composer install --no-dev --optimize-autoloader
RUN chown -R www-data:www-data /var/www
EXPOSE 9000
CMD ["php-fpm"]
