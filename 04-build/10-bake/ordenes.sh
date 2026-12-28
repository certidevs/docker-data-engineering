#!/usr/bin/env bash
# Orquestar builds con Docker Bake: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Leer antes de construir ===

docker buildx bake --print api 2>/dev/null

# === Construir el grupo ===

docker buildx bake --load --progress=quiet
docker image ls --filter reference='brujula-*'

docker image inspect -f '{{index .Config.Labels "org.opencontainers.image.version"}}' \
  brujula-api:dev

docker buildx bake test

# === Variables y matrices ===

docker buildx bake --var TAG=1.2.0 --print idiomas 2>/dev/null |
  grep -E '"portada-|brujula-portada|IDIOMA'

docker buildx bake --set '*.platform=linux/amd64,linux/arm64' --print 2>/dev/null

# === Cuántas construcciones a la vez ===

time docker buildx bake --progress=quiet --no-cache \
  --set '*.args.ESPERA=10' idiomas
time docker buildx bake --progress=quiet --no-cache \
  --set '*.args.ESPERA=10' --jobs 1 idiomas

# === Errores antes de construir ===

docker buildx bake -f mal.hcl --print
docker buildx bake --print noexiste

# === Tu turno ===

docker buildx bake --print idiomas
time docker buildx bake --progress=quiet --no-cache --set '*.args.ESPERA=10' \
  --jobs 2 idiomas
