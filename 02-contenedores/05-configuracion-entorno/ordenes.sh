#!/usr/bin/env bash
# Variables de entorno, etiquetas e inspect: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Pasar variables ===

docker run --rm --env-file app.env alpine:3 env
docker run --rm --env-file app.env -e LOG_LEVEL=error alpine:3 env
export TOKEN_DEMO=abc123; docker run --rm -e TOKEN_DEMO alpine:3 env

# === Quién gana cuando se repiten ===

docker pull python:3.14-slim
docker image inspect python:3.14-slim --format '{{range .Config.Env}}{{println .}}{{end}}'

# === No todo se configura con variables ===

docker run -d --name db -e POSTGRES_PASSWORD=solo-de-ejemplo postgres:18 postgres -c max_connections=250
docker exec db psql -U postgres -tc "show max_connections"

# === Etiquetas ===

docker run -d --name api --label proyecto=tienda --label entorno=dev alpine:3 sleep 300
docker run -d --name worker --label proyecto=blog alpine:3 sleep 300
docker ps --filter label=proyecto=tienda --format 'table {{.Names}}\t{{.Label "entorno"}}'
docker inspect api --format '{{json .Config.Labels}}'

docker rm -f $(docker ps -aq --filter label=proyecto=tienda)
docker rm -f worker

# === docker inspect: lo que se aplicó de verdad ===

docker run -d --name db -e POSTGRES_PASSWORD=solo-de-ejemplo postgres:18
docker inspect db --format '{{range .Config.Env}}{{println .}}{{end}}'
docker inspect db --format '{{.Config.Image}} {{.HostConfig.RestartPolicy.Name}}'
