#!/usr/bin/env bash
# Espacio en disco y limpieza segura: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Medir ===

docker volume create datos
docker run --rm -v datos:/d alpine:3 dd if=/dev/urandom of=/d/pedidos.bin bs=1M count=50
docker run -d --name web nginx:stable-alpine
docker run --name tarea alpine:3 true
printf 'FROM alpine:3\nRUN dd if=/dev/urandom of=/informe.bin bs=1M count=20\n' | docker build -q -t informe -

docker system df
docker system df -v | sed -n '/^Local Volumes/,/^Build/p'
docker ps -a --size --format 'table {{.Names}}\t{{.Size}}'

# === Imágenes: prune y prune -a ===

printf 'FROM alpine:3\nLABEL proyecto=demo\nCOPY version.txt /\n' > Dockerfile
echo 1 > version.txt && docker build -q -t demo:v1 .
echo 2 > version.txt && docker build -q -t demo:v2 .
docker create --name usa-v2 demo:v2

docker image ls --filter label=proyecto=demo
docker image prune -f --filter label=proyecto=demo
docker image prune -a -f --filter label=proyecto=demo
docker image ls --filter label=proyecto=demo

# === Contenedores y volúmenes, con filtro ===

docker rm -f web tarea usa-v2
docker run --name viejo1 --label proyecto=demo alpine:3 true
docker run --name viejo2 --label proyecto=demo alpine:3 true
docker run --name ajeno alpine:3 true
docker volume create --label proyecto=demo demo-cache

docker ps -a --format 'table {{.Names}}\t{{.Status}}'
docker container prune -f --filter label=proyecto=demo
docker ps -a --format 'table {{.Names}}\t{{.Status}}'
docker volume ls --filter label=proyecto=demo -q
docker volume rm $(docker volume ls --filter label=proyecto=demo -q)

# === Redes, caché y limpieza general ===

docker network prune
docker builder prune
docker system prune

# === Tu turno ===

docker build -q -t practica:v1 .
docker create --name uno practica:v1
docker create --name dos alpine:3

docker container prune -f --filter label=proyecto=practica
docker ps -a --format 'table {{.Names}}\t{{.Status}}'
