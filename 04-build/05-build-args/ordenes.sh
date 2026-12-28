#!/usr/bin/env bash
# ARG, ENV y secretos de build: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === La API con sus variables ===

docker build --build-arg API_TOKEN=tk_ejemplo_123 -t variables:1.0 .
docker run -d --name variables -p 127.0.0.1:8000:8000 variables:1.0
curl -s --retry 10 --retry-all-errors -w "\n" localhost:8000/estado
docker rm -f variables

# === Cambiar los valores ===

docker build --build-arg PYTHON_VERSION=3.13 --build-arg APP_ENV=pruebas \
  -t variables:pruebas .

APP_ENV=pruebas docker build --build-arg APP_ENV -t variables:pruebas .

# === El ámbito de ARG ===

docker build --progress=plain --no-cache -f Dockerfile.ambito . 2>&1 | grep redeclara

# === Por qué no sirven para secretos ===

docker history --no-trunc --format '{{.CreatedBy}}' variables:1.0 | grep -i token

docker build -q --build-arg API_TOKEN=tk_ejemplo_123 -f Dockerfile.env -t variables:env .
docker image inspect -f '{{json .Config.Env}}' variables:env

docker build --check . 2>&1 | sed -n '/^Check/,$p'

# === Tu turno ===

docker build --build-arg APP_ENV=pruebas --build-arg VERSION=1.4.0 -t variables:1.1 .
docker image inspect -f '{{index .Config.Labels "org.opencontainers.image.version"}}' \
  variables:1.1
docker history --no-trunc --format '{{.CreatedBy}}' variables:1.1 | grep -ci token
docker build --check .
