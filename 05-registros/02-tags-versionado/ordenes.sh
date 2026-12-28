#!/usr/bin/env bash
# Etiquetas, versiones y digests de imágenes: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Preparar el ejemplo ===

docker run -d --name registro -p 127.0.0.1:5001:5000 registry:3

# === Varias etiquetas para una imagen ===

docker build -q --build-arg VERSION=1.4.0 \
  -t localhost:5001/tienda:1.4.0 \
  -t localhost:5001/tienda:1.4 \
  -t localhost:5001/tienda:latest .
docker image ls --filter reference='localhost:5001/tienda'
docker push --all-tags localhost:5001/tienda

# === latest no significa la última ===

docker build -q --build-arg VERSION=1.4.1 \
  -t localhost:5001/tienda:1.4.1 -t localhost:5001/tienda:1.4 .
docker push -q localhost:5001/tienda:1.4.1
docker push -q localhost:5001/tienda:1.4
docker run --rm --pull=always localhost:5001/tienda:1.4
docker run --rm --pull=always localhost:5001/tienda:latest

# === Fijar por digest ===

DIGEST=$(docker image inspect localhost:5001/tienda:1.4.0 \
  --format '{{index .RepoDigests 0}}')
echo $DIGEST
docker build -q --build-arg VERSION=otra-cosa -t localhost:5001/tienda:1.4.0 .
docker push -q localhost:5001/tienda:1.4.0
docker run --rm --pull=always localhost:5001/tienda:1.4.0
docker run --rm $DIGEST
