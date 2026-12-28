#!/usr/bin/env bash
# Volúmenes y persistencia en Compose: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Comprobar que los datos siguen ===

docker compose up -d --wait
docker compose exec db psql -U postgres -d tienda -c "INSERT INTO productos (nombre) VALUES ('Webcam')"
docker compose down
docker compose up -d --wait
docker compose exec db psql -U postgres -d tienda -c "SELECT * FROM productos"

# === Borrar a propósito ===

docker compose exec -T db pg_dump -U postgres -f /tmp/copia.sql tienda
docker cp "$(docker compose ps -q db):/tmp/copia.sql" ./copia.sql

docker volume ls --filter label=com.docker.compose.project=volumen
docker compose down --volumes
docker volume ls --filter label=com.docker.compose.project=volumen

# === La ruta antigua de PostgreSQL ===

docker compose up -d
docker compose ps -a
docker compose logs --no-log-prefix db | head -n 12
