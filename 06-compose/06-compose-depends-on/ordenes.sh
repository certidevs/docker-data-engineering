#!/usr/bin/env bash
# depends_on: orden de arranque en Compose: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Arrancado no significa listo ===

docker compose -f sin-espera.yaml up -d
docker compose -f sin-espera.yaml logs app

# === Quién espera a qué ===

docker compose -f sin-espera.yaml down
docker compose up -d
docker compose logs app
docker compose ps -a

# === Si quitas la condición ===

docker compose down --volumes
docker compose up -d
docker compose logs migracion
