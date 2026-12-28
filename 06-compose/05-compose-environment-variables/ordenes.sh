#!/usr/bin/env bash
# Variables de entorno en Docker Compose: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Mirar antes de arrancar ===

cat .env
docker compose config

# === Quién gana ===

docker compose run --rm -q app
SALUDO=terminal docker compose run --rm -q app
docker compose run --rm -q -e SALUDO=run app

# === Exigir un valor ===

docker compose --env-file /dev/null config
