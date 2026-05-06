#!/bin/sh
set -eu

cd /var/www/html

mkdir -p cache custom modules themes data upload
touch config_override.php

chmod -R 775 cache custom modules themes data upload
chmod 775 config_override.php

if [ ! -f vendor/autoload.php ]; then
  composer install --no-dev --no-interaction --prefer-dist
fi

exec "$@"
