#!/usr/bin/env bash
# Servicios en Docker Compose: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Comprobación de salud ===

docker compose up -d --wait
docker compose ps
docker compose exec web getent hosts cache
docker compose exec cache redis-cli ping

# === Varias instancias ===

docker compose up -d --scale web=3
docker compose ps web

# === Un nombre fijo impide escalar ===

docker compose down
head -n 4 compose.yaml
docker compose up -d --scale web=2
