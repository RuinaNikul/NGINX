FROM alpine:3.20

RUN apk add --no-cache nginx

RUN mkdir -p /var/lib/nginx/tmp /var/log/nginx /etc/nginx/conf.d /usr/share/nginx/html \
    && chown -R nginx:nginx /var/lib/nginx /var/log/nginx /etc/nginx /usr/share/nginx

COPY nginx.conf /etc/nginx/nginx.conf

USER nginx

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
