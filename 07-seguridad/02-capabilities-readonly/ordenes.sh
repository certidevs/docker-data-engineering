#!/usr/bin/env bash
# Capabilities, solo lectura y seccomp: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Capabilities ===

docker run --rm alpine:3.23 grep CapEff /proc/self/status
docker run --rm --cap-drop ALL alpine:3.23 grep CapEff /proc/self/status
docker run --rm --cap-drop ALL alpine:3.23 chown nobody /tmp
docker run --rm --cap-drop ALL --cap-add CHOWN alpine:3.23 chown nobody /tmp && echo hecho

# === Solo las que hacen falta ===

docker run --rm --cap-drop ALL nginx:1.30-alpine 2>&1 | tail -n 1
docker run -d --name web --cap-drop ALL --cap-add CHOWN --cap-add SETGID \
  --cap-add SETUID -p 127.0.0.1:8080:80 nginx:1.30-alpine
sleep 2
curl -s -o /dev/null -w '%{http_code}\n' localhost:8080
docker inspect web --format 'CapDrop={{.HostConfig.CapDrop}} CapAdd={{.HostConfig.CapAdd}}'
docker rm -f web

# === no-new-privileges ===

docker build -f Dockerfile.setuid -t setuid:demo .
docker run --rm setuid:demo id-setuid
docker run --rm --security-opt no-new-privileges setuid:demo id-setuid

# === Sistema de archivos de solo lectura ===

docker run -d --name web --read-only nginx:1.30-alpine
sleep 2
docker logs web 2>&1 | grep -m1 emerg
docker rm -f web
docker run -d --name web --read-only --tmpfs /var/cache/nginx --tmpfs /run \
  -p 127.0.0.1:8080:80 nginx:1.30-alpine
sleep 2
curl -s -o /dev/null -w '%{http_code}\n' localhost:8080
docker exec web touch /usr/share/nginx/html/x
docker rm -f web

# === Gunicorn en solo lectura ===

docker build -f Dockerfile.api -t catalogo-api .
docker run -d --name api --read-only catalogo-api
sleep 3
docker logs api 2>&1 | tail -n 1
docker rm -f api
docker run -d --name api --read-only --tmpfs /tmp -p 127.0.0.1:8000:8000 catalogo-api
sleep 3
curl localhost:8000
docker logs api 2>&1 | tail -n 1
docker exec api touch /app/nota
docker rm -f api
docker run -d --name api --read-only --tmpfs /tmp -p 127.0.0.1:8000:8000 catalogo-api \
  gunicorn --bind 0.0.0.0:8000 --no-control-socket api:app
sleep 3
docker logs api

# === Seccomp ===

cat sin-mkdir.json
docker run --rm --security-opt seccomp=sin-mkdir.json alpine:3.23 mkdir /tmp/datos
docker run --rm alpine:3.23 grep Seccomp: /proc/self/status
docker run --rm --security-opt seccomp=unconfined \
  alpine:3.23 grep Seccomp: /proc/self/status

# === Todo junto en Compose ===

docker compose up -d
docker inspect $(docker compose ps -q web) --format \
  'CapDrop={{.HostConfig.CapDrop}} SoloLectura={{.HostConfig.ReadonlyRootfs}}'

# === Averiguar qué necesita tu aplicación ===

docker run -d --name observado nginx:1.30-alpine
sleep 2
docker diff observado
docker rm -f observado
