#!/usr/bin/env bash
# Logs: leer lo que dice un contenedor: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Consultar y filtrar ===

docker run -d --name app alpine:3 sh -c 'i=0; while true; do i=$((i+1))
  echo "pedido $i procesado"
  [ $((i%3)) = 0 ] && echo "ERROR pedido $i sin stock" >&2
  sleep 1; done'

docker logs --tail 4 app
docker logs --timestamps --since 3s app
docker logs --tail 6 app | grep -c ERROR
docker logs --tail 6 app 2>&1 | grep -c ERROR

# === Lo que no aparece ===

docker run -d --name enfichero alpine:3 \
  sh -c 'while true; do date +%T >> /var/log/app.log; sleep 1; done'
docker run -d --name web nginx:stable-alpine

docker logs enfichero
docker exec enfichero tail -n 2 /var/log/app.log
docker exec web ls -l /var/log/nginx

# === Driver y rotación ===

docker info --format '{{.LoggingDriver}}'
docker run -d --name rotado --log-driver local \
  --log-opt max-size=10m --log-opt max-file=3 nginx:stable-alpine
docker inspect rotado --format '{{json .HostConfig.LogConfig}}'
docker run -d --name mudo --log-driver none nginx:stable-alpine
docker logs mudo
