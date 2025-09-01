#!/bin/bash
if [ -z "$(ls -A /var/www/html)" ]; then
  composer create-project laravel/laravel /var/www/html
fi

composer install --optimize-autoloader --no-dev

chown -R www-data:www-data /var/www/html/storage /var/www/html/bootstrap/cache
chmod -R 775 /var/www/html/storage /var/www/html/bootstrap/cache

php-fpm