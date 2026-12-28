#!/usr/bin/env bash
# La CLI de Docker: ayuda, formatos y contextos: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === La forma de una orden ===

docker container ls
docker image pull alpine:3
docker volume create datos
docker network inspect bridge

# === La ayuda está en la terminal ===

docker --help
docker container --help
docker container stop --help

# === Filtrar filas con --filter ===

docker run -d --name web -p 127.0.0.1:8080:80 nginx:stable-alpine
docker run -d --name cache alpine:3 sleep 3600

docker ps --filter status=running
docker ps -a --filter ancestor=alpine:3

# === Elegir columnas con --format ===

docker ps --format 'table {{.Names}}\t{{.Image}}\t{{.Status}}'
docker ps --filter name=web --format json
docker inspect web --format '{{.State.Status}} desde {{.State.StartedAt}}'

docker ps -q

docker stop $(docker ps -q --filter ancestor=alpine:3)

# === Cómo descubrir los campos disponibles ===

docker inspect web --format '{{json .State}}'
docker inspect web --format '{{json .NetworkSettings.Networks}}'

# === Contextos: a qué motor hablas ===

docker context ls

docker context create servidor --docker host=ssh://usuario@servidor.example.com
docker context use servidor
docker ps
docker context use default

docker context inspect servidor
docker context update servidor --description "Servidor de pruebas"
docker context export servidor
docker context rm servidor
