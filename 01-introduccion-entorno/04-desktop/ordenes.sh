#!/usr/bin/env bash
# Recorrido por Docker Desktop: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Arranca el laboratorio ===

docker compose up -d --wait
docker compose ps

# === Los registros de un contenedor ===

curl -s -o /dev/null -w "%{http_code}\n" http://localhost:8080/precios

# === Un contenedor que no existe ===

docker stop web
docker compose stop web

docker desktop status
docker desktop version
