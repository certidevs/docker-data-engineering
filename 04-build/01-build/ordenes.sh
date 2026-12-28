#!/usr/bin/env bash
# Docker Build: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === La primera construcción ===

docker build -t brujula-api:1.0 .

# === Arrancar y comprobar ===

docker run -d --name brujula-api -p 127.0.0.1:3000:3000 brujula-api:1.0
curl http://localhost:3000
curl -w "\n" http://localhost:3000/productos
docker logs brujula-api

# === Las capas de la imagen ===

docker history --format "table {{.CreatedBy}}\t{{.Size}}" brujula-api:1.0

# === Cambiar una línea del código ===

docker build -t brujula-api:1.1 .

# === Cambiar algo arriba del todo ===

docker build -t brujula-api:1.2 .

# === Tu turno ===

docker build -t brujula-api:prueba .
