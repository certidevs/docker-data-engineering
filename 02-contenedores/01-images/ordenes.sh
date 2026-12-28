#!/usr/bin/env bash
# Imágenes, etiquetas y digests: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Descargar una imagen ===

docker pull nginx:stable-alpine

# === Listar e inspeccionar ===

docker image ls nginx
docker image inspect nginx:stable-alpine --format '{{.Os}}/{{.Architecture}}  cmd={{json .Config.Cmd}}'
docker image inspect nginx:stable-alpine --format '{{json .RepoDigests}}'

# === Las capas ===

docker history nginx:stable-alpine

# === Etiquetas y digests ===

docker image tag nginx:stable-alpine mi-web:1.0
docker image ls
docker pull nginx:no-existe
docker image rm mi-web:1.0

docker pull nginx@sha256:DIGEST_COPIADO
docker run -d --name web-fijo nginx@sha256:DIGEST_COPIADO
docker rm -f web-fijo

# === Plataformas ===

docker run --rm --platform linux/amd64 alpine:3 uname -m
