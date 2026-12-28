#!/usr/bin/env bash
# Proyecto: web, base de datos y caché con Compose: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Arrancar y verificar ===

docker compose up -d --wait
docker compose ps

curl -s localhost:8000
curl -s localhost:8000
docker compose exec db psql -U tienda -d tienda -c 'SELECT * FROM productos'
docker compose exec cache redis-cli get visitas

# === Volver al estado inicial ===

docker compose down --volumes
docker compose up -d --wait
curl -s localhost:8000
