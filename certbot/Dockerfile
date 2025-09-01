FROM certbot/certbot

COPY certbot-init.sh /certbot-init.sh

RUN chmod +x /certbot-init.sh

ENTRYPOINT ["/certbot-init.sh"]