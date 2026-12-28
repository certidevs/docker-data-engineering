#!/usr/bin/env bash
# Preparar servicios antes de arrancar con pre_start: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Arrancar y comprobar ===

docker compose up -d
docker compose ps -a
curl -s localhost:8080 | grep '<td'

# === Cuándo se repite un paso ===

docker compose up -d
curl -s localhost:8080 | grep rows
docker compose up -d --force-recreate web
sleep 2
curl -s localhost:8080 | grep rows

# === Si un paso falla ===

docker compose up -d --force-recreate web
echo $?
docker compose ps -a
docker ps -a --format 'table {{.Names}}\t{{.Status}}'
docker logs catalogo-web-pre_start-0
