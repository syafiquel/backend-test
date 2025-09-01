#!/bin/sh

# Only substitute the specified environment variables
export DOLLAR='$' # As a workaround to escape nginx variables
envsubst '${DOMAIN} ${MOSQUITTO_URL} ${PHP_FPM_SERVICE_URL} ${MOSQUITTO_SERVICE_URL}' < /etc/nginx/nginx.conf.template > /etc/nginx/nginx.conf

exec nginx -g 'daemon off;'
