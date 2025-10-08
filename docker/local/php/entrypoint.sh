#!/bin/bash

if [ ! -d "/var/www/html/vendor" ]; then
    composer install

fi

chown -R www-data:www-data storage
chmod -R 775 storage

exec "$@"
