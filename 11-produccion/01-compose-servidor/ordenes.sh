#!/usr/bin/env bash
# Desplegar con Docker Compose en un servidor: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Comprobar antes de desplegar ===

docker compose -f compose.yaml -f compose.prod.yaml config --quiet
echo "VERSION=1" > .env
docker compose -f compose.yaml -f compose.prod.yaml config web | grep -A 29 '^  web:'

# === Desplegar desde tu equipo ===

docker context create servidor --docker host=ssh://deploy@servidor.example
export DOCKER_CONTEXT=servidor COMPOSE_FILE=compose.yaml:compose.prod.yaml
docker compose up -d --wait --build --quiet-build
docker compose ps --format 'table {{.Service}}\t{{.Status}}'
curl -s http://servidor.example

# === Registros ===

curl -s http://servidor.example
docker compose logs --tail 3 web
docker inspect -f '{{json .HostConfig.LogConfig}}' tienda-web-1

# === Reinicios ===

curl -sS http://servidor.example/fallo
sleep 8; docker compose ps --format 'table {{.Service}}\t{{.Status}}'
docker inspect -f 'reinicios: {{.RestartCount}}' tienda-web-1
curl -s http://servidor.example

# === Actualizar y volver atrás ===

VERSION=2 docker compose build -q web
VERSION=2 docker compose up -d --no-deps --wait web
curl -s http://servidor.example
VERSION=1 docker compose up -d --no-deps --no-build --wait web
curl -s http://servidor.example

# === Copiar los datos ===

docker run --rm -v tienda_datos:/data:ro alpine:3 tar czf - -C /data . > datos.tgz
tar tzf datos.tgz

# === Mantenimiento ===

docker compose pull redis
docker compose build --pull web
docker compose up -d --wait
