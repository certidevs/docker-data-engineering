#!/usr/bin/env bash
# Redes propias y DNS entre contenedores: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Resolver por nombre ===

docker network create tienda
docker run -d --name web --network tienda nginx:stable-alpine
docker run --rm --network tienda alpine:3 wget -qO- http://web | grep '<h1>'
docker run --rm --network tienda alpine:3 cat /etc/resolv.conf | grep nameserver

# === Una aplicación y su base de datos ===

docker run -d --name db --network tienda -e POSTGRES_PASSWORD=solo-de-ejemplo postgres:18
docker exec db sh -c 'until pg_isready -h localhost -q; do sleep 1; done'
docker run --rm --network tienda -e PGPASSWORD=solo-de-ejemplo postgres:18 psql -h db -U postgres -tc 'select 42'
docker run --rm -e PGPASSWORD=solo-de-ejemplo postgres:18 psql -h db -U postgres -tc 'select 42'

# === El nombre del servidor, como configuración ===

docker run --rm --network tienda -e PGHOST=db -e PGUSER=postgres -e PGPASSWORD=solo-de-ejemplo postgres:18 psql -tc 'select 42'

# === Alias de red ===

docker run -d --name api1 --network tienda --network-alias api nginx:stable-alpine
docker run -d --name api2 --network tienda --network-alias api nginx:stable-alpine
docker run --rm --network tienda alpine:3 nslookup -type=a api | grep -A1 'Name:'
docker inspect api1 --format '{{json .NetworkSettings.Networks.tienda.DNSNames}}'

docker network create otra
docker network connect --alias basedatos otra db

# === Separar capas con varias redes ===

docker network create frontal
docker network create --internal trasera
docker run -d --name proxy --network frontal -p 127.0.0.1:8081:80 nginx:stable-alpine
docker run -d --name app --network frontal nginx:stable-alpine
docker network connect trasera app
docker run -d --name datos --network trasera -e POSTGRES_PASSWORD=solo-de-ejemplo postgres:18
docker exec app getent hosts datos
docker exec proxy getent hosts datos || echo "proxy no encuentra datos"

# === Diagnosticar un nombre que no resuelve ===

docker rm -f -v web db api1 api2 proxy app datos
docker network rm tienda otra frontal trasera

# === Tu turno ===

docker network create practica
docker run -d --name pg --network practica --network-alias basedatos \
  -e POSTGRES_PASSWORD=solo-de-ejemplo postgres:18
docker exec pg sh -c 'until pg_isready -h localhost -q; do sleep 1; done'

docker run --rm --network practica -e PGPASSWORD=solo-de-ejemplo postgres:18 \
  psql -h basedatos -U postgres -tc 'select 42'
docker run --rm -e PGPASSWORD=solo-de-ejemplo postgres:18 \
  psql -h basedatos -U postgres -tc 'select 42'
