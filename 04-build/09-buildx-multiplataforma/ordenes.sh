#!/usr/bin/env bash
# Imágenes multiplataforma con buildx: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Una imagen está compilada para un procesador ===

docker version --format '{{.Server.Os}}/{{.Server.Arch}}'

# === Construir para las dos plataformas ===

docker build --platform linux/amd64,linux/arm64 -t brujula-mp:1 . 2>&1 |
  grep 'go build' | sort -u

docker image ls --tree brujula-mp

docker run --rm --platform linux/amd64 brujula-mp:1
docker run --rm --platform linux/arm64 brujula-mp:1

# === Emulación frente a compilación cruzada ===

time docker build -q --no-cache --platform linux/amd64,linux/arm64 -t brujula-mp:2 .
time docker build -q --no-cache --platform linux/amd64,linux/arm64 \
  -f Dockerfile.emulado -t brujula-mp:emu .

# === El error de arquitectura ===

docker build -q -f Dockerfile.loong -t brujula-mp:loong .
docker run --rm brujula-mp:loong

# === Tu turno ===

docker build --platform linux/amd64,linux/arm64 -t brujula-mp:tt .
docker run --rm --platform linux/amd64 brujula-mp:tt
docker run --rm --platform linux/arm64 brujula-mp:tt
