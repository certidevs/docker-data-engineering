#!/usr/bin/env bash
# Volúmenes: datos que sobreviven al contenedor: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Crear, escribir y leer un volumen ===

docker volume create datos
docker run --rm -v datos:/data alpine:3 sh -c 'echo guardado > /data/nota.txt'
docker run --rm --mount type=volume,src=datos,dst=/otra alpine:3 cat /otra/nota.txt
docker volume ls
docker volume inspect datos --format '{{.Driver}} {{.Mountpoint}}'

# === La base de datos de Brújula sobre un volumen ===

docker compose up -d --wait

docker compose exec postgres psql -U brujula -d brujula \
  -c "insert into productos values (137, 'Gorra Cima', 'Accesorios', 14.90, 6.20)"
docker compose down
docker volume ls
docker compose up -d --wait
docker compose exec postgres psql -U brujula -d brujula -tc 'select count(*) from productos'

# === El montaje que ya no vale ===

# La lección enseña este error a propósito
docker run -d --name antigua -e POSTGRES_PASSWORD=solo-de-ejemplo \
  -v pgviejo:/var/lib/postgresql/data postgres:18.7-alpine
docker wait antigua
docker ps -a --filter name=antigua --format '{{.Names}} {{.Status}}'
docker logs antigua

# === Sin -v también hay un volumen ===

docker run -d --name usa -v datos:/data alpine:3 sleep 300
docker volume rm datos
docker ps -a --filter volume=datos --format '{{.Names}} {{.Status}}'
docker run -d --name anon -v /data alpine:3 sleep 300
docker volume ls
docker rm -f -v anon usa && docker volume ls

# === Mirar dentro antes de borrar ===

docker ps -a --filter volume=brujula-docker_pgdata
docker run --rm -v brujula-docker_pgdata:/v:ro alpine:3 cat /v/18/docker/PG_VERSION
docker run --rm -v brujula-docker_pgdata:/v:ro alpine:3 du -sh /v

# === Montar sobre una carpeta que ya tiene ficheros ===

docker run --rm -v html:/usr/share/nginx/html nginx:stable-alpine ls /usr/share/nginx/html
docker run --rm -v html:/x alpine:3 ls /x
