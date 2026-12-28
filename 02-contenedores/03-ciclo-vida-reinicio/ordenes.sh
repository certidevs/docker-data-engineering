#!/usr/bin/env bash
# Ciclo de vida y políticas de reinicio: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Los estados ===

docker create --name tarea alpine:3 sleep 300
docker inspect tarea --format '{{.State.Status}}'
docker start tarea
docker pause tarea
docker inspect tarea --format '{{.State.Status}}'
docker unpause tarea
docker kill tarea
docker inspect tarea --format '{{.State.Status}} exit={{.State.ExitCode}}'

# === Un programa que no atiende la señal ===

docker run -d --name sin-manejador -v ./sin_manejador.py:/app.py:ro \
  python:3.14-slim python /app.py
docker run -d --name con-manejador -v ./con_manejador.py:/app.py:ro \
  python:3.14-slim python /app.py
time docker stop sin-manejador
time docker stop con-manejador
docker inspect sin-manejador con-manejador --format '{{.Name}} exit={{.State.ExitCode}}'
docker logs con-manejador

# === Cambiar el plazo ===

docker start sin-manejador
time docker stop --timeout 2 sin-manejador

# === --init cuando no puedes tocar el programa ===

docker run -d --name sin-init alpine:3 sleep 300
docker run -d --name con-init --init alpine:3 sleep 300
time docker stop sin-init
time docker stop con-init
docker inspect sin-init con-init --format '{{.Name}} exit={{.State.ExitCode}}'

docker run --rm alpine:3 ps -o pid,args
docker run --rm --init alpine:3 ps -o pid,args

# === Borrar al terminar con --rm ===

docker run --rm node:24-slim node -e "console.log(6 * 7)"

# === Políticas de reinicio ===

docker run -d --name falla --restart on-failure:3 alpine:3 sh -c 'echo arrancando; exit 1'
docker inspect falla --format '{{.State.Status}} reinicios={{.RestartCount}}'
sleep 8; docker inspect falla --format '{{.State.Status}} reinicios={{.RestartCount}} exit={{.State.ExitCode}}'
docker logs falla

docker update --restart unless-stopped falla
