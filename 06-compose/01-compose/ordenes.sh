#!/usr/bin/env bash
# Docker Compose: tu primera aplicación: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Comprobar y arrancar ===

docker compose config --quiet

docker compose up -d
docker compose ps
curl -s localhost:8080

# === Ver lo que está pasando ===

docker compose logs --tail 3 reloj
docker compose logs --follow web
docker compose exec web ls /usr/share/nginx/html

# === Parar, reanudar y reiniciar ===

docker compose stop reloj
docker compose ps -a
docker compose start reloj

# === Aplicar cambios y borrar ===

docker compose up -d

docker compose down

# === Cuando algo falla ===

docker run -d --name otro-web -p 127.0.0.1:8080:80 nginx:stable-alpine
docker compose up -d
docker ps --filter publish=8080 --format 'table {{.Names}}\t{{.Ports}}'
docker rm -f otro-web
