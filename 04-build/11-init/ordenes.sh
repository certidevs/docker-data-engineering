#!/usr/bin/env bash
# Inicializar un proyecto con docker init: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === El asistente ===

docker init

# === Arrancar lo que propone ===

docker compose up -d --build
curl localhost:8000/tareas
docker compose exec server id
docker compose logs server

# === Revisar el Dockerfile ===

docker build --check .

# === Tu turno ===

docker compose up -d --build
curl localhost:9000/tareas
curl localhost:8000/tareas
