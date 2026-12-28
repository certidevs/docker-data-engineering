#!/usr/bin/env bash
# Arquitectura de Docker: cliente, daemon y registros: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === El recorrido de un docker run ===

docker version --format '{{range .Server.Components}}{{.Name}} {{.Version}}{{println}}{{end}}'
docker info --format 'Almacén: {{.Driver}}  Runtime por defecto: {{.DefaultRuntime}}'

# === El cliente solo habla con la API ===

curl -s --unix-socket /var/run/docker.sock http://localhost/_ping && printf '\n'
curl -s --unix-socket /var/run/docker.sock http://localhost/containers/json | cut -c1-240

# === El demonio, containerd y el shim ===

docker run -d --name web nginx:stable-alpine
ps -o pid,ppid,args | grep -E 'dockerd|containerd|nginx: master' | grep -v grep | cut -c1-100
docker top web -o pid,ppid,args | head -n 4
docker rm -f web

# === Registros ===

docker buildx imagetools inspect nginx:stable-alpine | head -n 16
