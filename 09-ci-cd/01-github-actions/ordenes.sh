#!/usr/bin/env bash
# Docker en GitHub Actions: construir y publicar: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Revisar el fichero antes de subirlo ===

docker run --rm -v "$PWD:/repo" -w /repo rhysd/actionlint:1.7.12 && echo "workflow correcto"

# === Ensayar en tu equipo ===

docker run -d --name registro -p 127.0.0.1:5001:5000 registry:3
docker buildx create --name multi --driver docker-container --driver-opt network=host
docker buildx build --platform linux/amd64,linux/arm64 --builder multi \
  -t localhost:5001/catalogo:1.0.0 --push .
docker buildx imagetools inspect localhost:5001/catalogo:1.0.0

docker buildx build --builder multi --platform linux/amd64,linux/arm64 \
  --cache-to type=registry,ref=localhost:5001/catalogo:cache,mode=max --output type=cacheonly .
docker buildx create --name limpio --driver docker-container --driver-opt network=host
docker buildx build --builder limpio --platform linux/amd64,linux/arm64 \
  --cache-from type=registry,ref=localhost:5001/catalogo:cache --output type=cacheonly .

# === Tu turno ===

docker buildx build --platform linux/amd64,linux/arm64,linux/arm/v7 --builder multi \
  -t localhost:5001/catalogo:1.1.0 --push .
docker buildx imagetools inspect localhost:5001/catalogo:1.1.0

docker rm -f -v registro
docker buildx rm multi limpio
