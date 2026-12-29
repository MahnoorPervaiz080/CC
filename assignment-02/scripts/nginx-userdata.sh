#!/bin/bash
yum update -y
yum install -y nginx openssl

mkdir -p /etc/nginx/ssl /var/cache/nginx /usr/share/nginx/html/errors

openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
  -keyout /etc/nginx/ssl/nginx.key \
  -out /etc/nginx/ssl/nginx.crt \
  -subj "/CN=nginx-proxy.local"

cat <<HTML > /usr/share/nginx/html/errors/404.html
<h1>404 - Page Not Found (Custom Error Page)</h1>
HTML

cat <<HTML > /usr/share/nginx/html/errors/50x.html
<h1>50x - Backend Unavailable (Custom Error Page)</h1>
HTML

systemctl start nginx
systemctl enable nginx
