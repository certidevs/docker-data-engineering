#!/usr/bin/env bash
# Elegir la imagen base: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Las variantes de una misma imagen ===

docker pull python:3.14
docker pull python:3.14-slim
docker pull python:3.14-alpine
docker pull gcr.io/distroless/python3-debian13:nonroot
docker image ls --filter reference='python:3.14*' --filter reference='gcr.io/distroless/python3*'

# === Imágenes sin shell ===

docker image inspect gcr.io/distroless/python3-debian13:nonroot --format 'User={{.Config.User}} Entrypoint={{.Config.Entrypoint}}'
docker run --rm --entrypoint sh gcr.io/distroless/python3-debian13:nonroot

docker build -t bases:distroless .
docker run -d --name bases -p 127.0.0.1:8000:8000 bases:distroless
curl localhost:8000/salud

# === El error de mezclar versiones ===

docker build -q -f Dockerfile.mezcla -t bases:mezcla .
docker run --rm bases:mezcla

# === Docker Hardened Images ===

docker login dhi.io
docker pull dhi.io/python:3.14

# === Tu turno ===

docker build -q -f Dockerfile.mezcla -t bases:mezcla .
docker run --rm bases:mezcla
