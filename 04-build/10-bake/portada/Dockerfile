FROM nginx:1.30-alpine
ARG IDIOMA=es
ARG ESPERA=0
COPY index.html /usr/share/nginx/html/index.html
RUN sleep "$ESPERA" && sed -i "s/__IDIOMA__/$IDIOMA/g" /usr/share/nginx/html/index.html
