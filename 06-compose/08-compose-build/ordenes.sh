#!/usr/bin/env bash
# Construir imágenes desde Docker Compose: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Construir y arrancar ===

docker compose build
docker image ls tienda/api

# === El error más común: la versión antigua ===

docker compose up -d
sleep 1
curl -s localhost:8000
# cambia "Hola" por "Buenas" en app.py
docker compose up -d
curl -s localhost:8000
docker compose up -d --build --quiet-build
sleep 1
curl -s localhost:8000

# === En Windows: los finales de línea ===

#!/bin/sh
echo "Servicio listo"
