#!/bin/sh

if [ "$ENVIRONMENT" = "LOCAL" ]; then
    echo "Running in local environment. Generating self-signed certificate."
    if [ ! -f "/etc/letsencrypt/live/$DOMAIN/fullchain.pem" ]; then
        mkdir -p "/etc/letsencrypt/live/$DOMAIN"
        openssl req -x509 -nodes -newkey rsa:2048 \
            -keyout "/etc/letsencrypt/live/$DOMAIN/privkey.pem" \
            -out "/etc/letsencrypt/live/$DOMAIN/fullchain.pem" \
            -days 365 -subj "/CN=$DOMAIN"
        cp "/etc/letsencrypt/live/$DOMAIN/fullchain.pem" "/etc/letsencrypt/live/$DOMAIN/cert.pem"
    else
        echo "Self-signed certificate already exists for $DOMAIN."
    fi
elif [ "$ENVIRONMENT" = "SERVER" ] || [ "$ENVIRONMENT" = "production" ]; then
    echo "Running in SERVER environment. Obtaining certificate from Let's Encrypt."
    mkdir -p /var/www/certbot/.well-known/acme-challenge
    certbot certonly --webroot \
            --webroot-path=/var/www/certbot \
            --email ${EMAIL} \
            --agree-tos --no-eff-email \
            -d ${DOMAIN} --non-interactive
else
    echo "Unknown ENVIRONMENT: $ENVIRONMENT"
    exit 1
fi

