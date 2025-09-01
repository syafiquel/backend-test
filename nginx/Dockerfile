FROM nginx:alpine

#COPY nginx.conf /etc/nginx/nginx.conf

COPY nginx-entrypoint.sh /nginx-entrypoint.sh

RUN chmod +x /nginx-entrypoint.sh

ENTRYPOINT ["/nginx-entrypoint.sh"]
