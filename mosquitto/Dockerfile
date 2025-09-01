FROM eclipse-mosquitto:1.6.15-openssl

RUN apk add --no-cache gettext

COPY mosquitto-init.sh /mosquitto-init.sh
RUN chmod +x /mosquitto-init.sh

#ENTRYPOINT ["/mosquitto-init.sh"]
ENTRYPOINT ["/bin/sh"]