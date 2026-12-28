#!/usr/bin/env bash
# Docker Build Cloud: construcciones remotas: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Crear y conectar el constructor ===

docker login
docker buildx create --driver cloud ORGANIZACION/NOMBRE
docker buildx ls

# === Construir ===

docker buildx build --builder cloud-ORGANIZACION-NOMBRE -t usuario/catalogo:1.0.0 .

docker buildx ls
docker buildx du

# === Dónde acaba el resultado ===

docker buildx build --builder cloud-ORGANIZACION-NOMBRE --platform linux/amd64,linux/arm64 -t usuario/catalogo:1.0.0 --push .

# === Con Compose ===

docker compose build --builder cloud-ORGANIZACION-NOMBRE
