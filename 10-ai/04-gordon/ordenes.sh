#!/usr/bin/env bash
# Gordon: el asistente de Docker con docker ai: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Formas de usarlo ===

docker ai

docker ai "list my running containers"

# === Un caso práctico ===

docker build -t saludo .
docker run -d --name saludo -p 127.0.0.1:8000:8000 saludo
curl -sS localhost:8000

docker ai "El contenedor saludo está en marcha pero curl localhost:8000 falla. Averigua la causa y explícala antes de cambiar nada"

docker rm -f saludo
docker build -t saludo .
docker run -d --name saludo -p 127.0.0.1:8000:8000 saludo
curl -sS localhost:8000

# === Otro encargo: revisar un Dockerfile ===

docker ai "Revisa mi Dockerfile y enumera mejoras ordenadas por importancia, sin modificar ficheros"

docker build --check .
