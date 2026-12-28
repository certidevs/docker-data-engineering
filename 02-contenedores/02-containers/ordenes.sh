#!/usr/bin/env bash
# Ejecutar y gestionar contenedores: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Anatomía de docker run ===

docker run [OPCIONES] IMAGEN [COMANDO] [ARGUMENTOS]

docker run --rm alpine:3 echo "hola desde el contenedor"

docker run --rm -it alpine:3 sh

# === La portada, en segundo plano ===

docker run -d --name web -p 127.0.0.1:8080:80 \
  -v ./web:/usr/share/nginx/html:ro nginx:1.30-alpine
docker ps
curl -s http://localhost:8080 | grep '<h1>'
docker logs --tail 3 web

# === Parar, arrancar y borrar ===

docker stop web
docker ps -a
docker start web
docker rm web
docker rm -f web

# === Una base de datos que tarda en estar lista ===

docker run -d --name db -e POSTGRES_PASSWORD=solo-de-ejemplo postgres:18.7-alpine
docker exec db pg_isready -h 127.0.0.1 -U postgres
until docker exec db pg_isready -q -h 127.0.0.1 -U postgres; do sleep 2; done
docker exec db pg_isready -h 127.0.0.1 -U postgres
docker exec db psql -U postgres -c 'create table productos(nombre text)' \
  -c "insert into productos values ('Bota Ordesa')" -c 'select * from productos'

# === La configuración no cambia después ===

docker rm -f web
docker run -d --name web -p 127.0.0.1:8081:80 \
  -v ./web:/usr/share/nginx/html:ro nginx:1.30-alpine

# === Dos errores al crear ===

docker run -d --name web nginx:1.30-alpine
docker run -d --name web2 -p 127.0.0.1:8081:80 nginx:1.30-alpine
docker ps -a

# === El contenedor que se para solo ===

docker run -d --name efimero alpine:3
docker wait efimero
docker ps -a --filter name=efimero

# === Leer el código de salida ===

docker run --rm alpine:3 no-existe; echo $?
docker run --rm alpine:3 /etc; echo $?
docker run --rm --no-existe alpine:3; echo $?
