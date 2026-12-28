#!/usr/bin/env bash
# Varios ficheros Compose y entornos: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === El override, el desarrollo por defecto ===

docker compose config web
docker compose up -d --wait
docker compose ps

# === El fichero de producción ===

docker compose -f compose.yaml -f compose.prod.yaml config web

# === Fijar la combinación con COMPOSE_FILE ===

export COMPOSE_FILE=compose.yaml:compose.prod.yaml
docker compose config --format json web | grep -E '"(ENTORNO|published|restart)"'
unset COMPOSE_FILE
