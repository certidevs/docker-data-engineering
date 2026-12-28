#!/usr/bin/env bash
# Migrar a Docker Hardened Images: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === El punto de partida ===

docker build -f Dockerfile.antes -t inventario:antes .
docker run -d --name antes -p 127.0.0.1:8000:8000 inventario:antes
sleep 3
curl localhost:8000
docker exec antes sh -c 'id; command -v apt-get; command -v pip'

# === El patrón: construir aquí, ejecutar allí ===

docker login dhi.io
docker build -f Dockerfile.dhi -t inventario:dhi .

# === Comprobar lo que descargas ===

docker scout attest list dhi.io/python:3.13
docker scout sbom registry://dhi.io/python:3.13 --format list

# === La misma idea sin cuenta ===

docker build -f Dockerfile.distroless -t inventario:minima .
docker run -d --name minima -p 127.0.0.1:8080:8000 inventario:minima
sleep 3
curl localhost:8080
docker exec minima sh
docker images inventario --format '{{.Tag}} {{.Size}}'

# === Depurar sin shell ===

docker pull busybox:musl
docker run --rm --pid container:minima \
  --mount type=image,source=busybox:musl,destination=/dbg \
  --entrypoint /dbg/bin/ps inventario:minima aux

# === Tu turno ===

docker build -f Dockerfile.distroless -t inventario:minima .
docker run --rm --entrypoint /app/venv/bin/python inventario:minima -m pip --version
