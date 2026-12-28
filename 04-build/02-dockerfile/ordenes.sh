#!/usr/bin/env bash
# Crear imágenes con Dockerfile: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === La API de tareas ===

docker build -t tareas:1.0 .
docker run -d --name tareas -p 127.0.0.1:8000:8000 tareas:1.0
docker ps
curl -w "\n" http://localhost:8000/tareas
docker exec tareas id

# === ENTRYPOINT y CMD ===

docker run --rm tareas:1.0 --version

# === Formato exec y formato shell ===

docker build -q -f Dockerfile.shell -t worker:shell .
docker build -q -f Dockerfile.exec -t worker:exec .
docker run -d --name w-shell worker:shell
docker run -d --name w-exec worker:exec
time docker stop w-shell
time docker stop w-exec
docker inspect -f "{{.Name}} {{.State.ExitCode}}" w-shell w-exec

# === Revisar antes de construir ===

docker build --check -f Dockerfile.revisar .

# === Gunicorn en solo lectura ===

docker run -d --name solo-lectura --read-only --tmpfs /tmp tareas:1.0
docker logs solo-lectura
docker run -d --name sin-socket --read-only --tmpfs /tmp tareas:1.0 \
  --bind 0.0.0.0:8000 --no-control-socket app:app
docker logs sin-socket

# === Tu turno ===

docker rm -f tareas
docker build -t tareas:1.1 .
docker run -d --name tareas -p 127.0.0.1:8000:8000 tareas:1.1
