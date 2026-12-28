#!/usr/bin/env bash
# Copiar y restaurar volúmenes: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Copiar el volumen con la base parada ===

docker compose exec postgres psql -U brujula -d brujula -c \
  'select (select count(*) from productos) productos, count(*) pedidos from pedidos'
docker compose stop postgres
docker run --rm -v brujula-docker_pgdata:/origen:ro -v "$(pwd):/copia" alpine:3 \
  tar czf /copia/pgdata.tar.gz -C /origen .
ls -lh pgdata.tar.gz
tar tzf pgdata.tar.gz | grep '18/docker/PG_VERSION'

# === Restaurar en un volumen vacío y comprobarlo ===

docker volume create pgdata-copia
docker run --rm -v pgdata-copia:/destino -v "$(pwd):/copia:ro" alpine:3 \
  tar xzf /copia/pgdata.tar.gz -C /destino
docker run --rm -v brujula-docker_pgdata:/a:ro -v pgdata-copia:/b:ro alpine:3 \
  sh -c 'diff -r /a /b && echo IGUALES'
docker run -d --name prueba -v pgdata-copia:/var/lib/postgresql postgres:18.7-alpine
docker exec prueba sh -c 'until pg_isready -h localhost -q; do sleep 1; done'
docker exec prueba psql -U brujula -d brujula -c \
  'select (select count(*) from productos) productos, count(*) pedidos from pedidos'
docker rm -f prueba
docker compose start postgres

# === La 19 no abre el volumen de la 18 ===

# La lección enseña este error a propósito
docker compose stop postgres
docker run -d --name con19 -e POSTGRES_PASSWORD=brujula_local \
  -v brujula-docker_pgdata:/var/lib/postgresql postgres:19-alpine
docker wait con19
docker ps -a --filter name=con19 --format '{{.Names}} {{.Status}}'
docker logs con19

# === Pasar a la 19 con pg_dump ===

docker compose up -d --wait
docker run --rm --network brujula-docker_default -e PGPASSWORD=brujula_local \
  postgres:19-alpine pg_dump -h postgres -U brujula -d brujula > brujula.sql
docker volume create pgdata19
docker run -d --name brujula19 -v pgdata19:/var/lib/postgresql -e POSTGRES_USER=brujula \
  -e POSTGRES_PASSWORD=brujula_local -e POSTGRES_DB=brujula postgres:19-alpine
docker exec brujula19 sh -c 'until pg_isready -h localhost -q; do sleep 1; done'
docker exec -i brujula19 psql -q -U brujula -d brujula -v ON_ERROR_STOP=1 < brujula.sql
docker exec brujula19 psql -U brujula -d brujula -c 'show server_version'
docker exec brujula19 psql -U brujula -d brujula -c \
  'select (select count(*) from productos) productos, count(*) pedidos from pedidos'

# === Tu turno ===

docker exec -i brujula19 psql -q -U brujula -d prueba -v ON_ERROR_STOP=1 < brujula.sql
echo $?
docker exec brujula19 psql -U brujula -d prueba -c 'select count(*) from pedidos'
