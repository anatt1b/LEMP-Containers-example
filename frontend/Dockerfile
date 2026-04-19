# syntax=docker/dockerfile:1

# Käytetään kevyttä Nginx-imagea pohjana
FROM nginx:1.27-alpine

# Kopioidaan Nginx-konfiguraatio
COPY frontend/nginx.conf /etc/nginx/nginx.conf

# Kopioidaan staattinen HTML-sivu
COPY frontend/index.html /usr/share/nginx/html/index.html

# Frontend kuuntelee porttia 80
EXPOSE 80