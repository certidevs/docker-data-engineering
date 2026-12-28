#!/usr/bin/env bash
# Contenedores sin root y modo rootless: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Root frente a un usuario sin privilegios ===

docker build -t visitas:1.0 .
docker build -f Dockerfile.root -t visitas:root .
docker run --rm visitas:root id
docker run --rm visitas:root sh -c 'echo cambiado >> app.py && tail -1 app.py'
docker run --rm visitas:1.0 id
docker run --rm visitas:1.0 sh -c 'echo cambiado >> app.py'

# === El error de permisos en una carpeta ===

docker build -f Dockerfile.sin-permisos -t visitas:sin-permisos .
docker run -d --name visitas -p 127.0.0.1:8000:8000 visitas:sin-permisos
sleep 2
curl localhost:8000
docker logs visitas 2>&1 | grep Error
docker run --rm visitas:sin-permisos ls -ld datos
docker rm -f visitas

# === Con volúmenes ===

docker run -d --name visitas -p 127.0.0.1:8000:8000 \
  -v visitas-datos:/app/datos visitas:1.0
sleep 2
curl localhost:8000
curl localhost:8000
docker exec visitas ls -ld datos datos/visitas.log

# === Cuando el programa escribe en su carpeta personal ===

docker rm -f visitas
docker build -f Dockerfile.api -t catalogo-api .
docker run -d --name api -p 127.0.0.1:8001:8000 catalogo-api
sleep 3
curl localhost:8001
docker logs api
docker exec api sh -c 'id; ls -ld $HOME 2>&1'
docker rm -f api
docker run -d --name api -p 127.0.0.1:8001:8000 catalogo-api \
  gunicorn --bind 0.0.0.0:8000 --no-control-socket api:app
sleep 3
docker logs api

# === Revisa las imágenes que ya usas ===

docker pull -q postgres:18.7-alpine
docker image inspect visitas:1.0 --format '[{{.Config.User}}]'
docker image inspect postgres:18.7-alpine --format '[{{.Config.User}}]'

docker run -d --name pg -e POSTGRES_PASSWORD=clave-de-ejemplo postgres:18.7-alpine
sleep 8
docker top pg
docker rm -f -v pg

# === El modo rootless ===

docker run -d --name motor-rootless --privileged docker:29-dind-rootless
sleep 15
export R=DOCKER_HOST=unix:///run/user/1000/docker.sock
docker exec -e $R motor-rootless docker info -f '{{.SecurityOptions}}'
docker exec -e $R motor-rootless docker run -d -q --name demo alpine:3.23 sleep 300
docker exec -e $R motor-rootless docker exec demo id | cut -d' ' -f1
docker exec motor-rootless ps -o user,pid,args | grep -E 'USER| (slirp4netns|sleep) '

# === Tu turno ===

docker rm -f api
docker build -f Dockerfile.api -t catalogo-api .
docker run -d --name api -p 127.0.0.1:8001:8000 catalogo-api
sleep 3
