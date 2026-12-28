#!/usr/bin/env bash
# Diagnosticar contenedores que fallan: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Códigos de salida ===

docker run --rm alpine:3 sh -c 'exit 3'; echo $?
docker run --rm alpine:3 /etc; echo $?
docker run --rm alpine:3 noexiste; echo $?
docker run --rm --noexiste alpine:3; echo $?
docker run -d --name terco alpine:3 sleep 300
docker stop -t 2 terco
docker inspect terco --format '{{.State.ExitCode}} OOMKilled={{.State.OOMKilled}}'

# === Reinicio sin fin ===

docker run -d --name api --restart always alpine:3 \
  sh -c 'echo "falta DATABASE_URL" >&2; exit 1'
sleep 8; docker ps -a --format 'table {{.Names}}\t{{.Status}}'
docker inspect api --format 'reinicios={{.RestartCount}} codigo={{.State.ExitCode}}'
docker logs --tail 2 api
docker update --restart no api && docker stop api

# === Comprobar la hipótesis ===

docker inspect api --format '{{range .Config.Env}}{{println .}}{{end}}'
docker rm api
docker run -d --name api -e DATABASE_URL=postgresql://db/tienda alpine:3 sh -c '
  test -n "$DATABASE_URL" || { echo "falta DATABASE_URL" >&2; exit 1; }
  echo conectado; sleep 300'
docker logs api

# === Memoria y eventos ===

docker run --name goloso -m 32m --memory-swap 32m python:3.14-slim \
  python -c 'x = bytearray(100*1024*1024)'
docker inspect goloso --format 'ExitCode={{.State.ExitCode}} OOMKilled={{.State.OOMKilled}}'
docker events --since 1m --until 0s --filter container=goloso \
  --format '{{.Action}} {{.Actor.Attributes.exitCode}}'

# === Sin subredes libres ===

i=0
while docker network create --label prueba=subredes red-$((i+1)) >/dev/null; do
  i=$((i+1))
done
echo "se han creado $i redes"
docker network inspect red-1 --format '{{(index .IPAM.Config 0).Subnet}}'
docker network prune -f --filter label=prueba=subredes >/dev/null
docker network create red-otra
docker network rm red-otra

docker info --format '{{.DefaultAddressPools}}'
for i in $(seq 1 40); do
  docker network create --label prueba=subredes red-$i >/dev/null
done
docker network ls -q --filter label=prueba=subredes | wc -l
docker network inspect red-40 --format '{{(index .IPAM.Config 0).Subnet}}'
docker network prune -f --filter label=prueba=subredes >/dev/null

# === Tu turno ===

docker run -d --name falla --restart on-failure:2 alpine:3 sh -c 'echo arrancando; noexiste'

docker inspect falla --format '{{.RestartCount}} {{.State.ExitCode}}'
docker events --since 5m --until 0s --filter container=falla --filter event=die \
  --format '{{.Actor.Attributes.exitCode}}'
docker logs falla
