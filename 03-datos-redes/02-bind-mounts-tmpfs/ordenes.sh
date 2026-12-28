#!/usr/bin/env bash
# Bind mounts y tmpfs: tu carpeta y la memoria: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Un bind mount enseña tu carpeta ===

docker run -d --name portada -p 127.0.0.1:8080:80 \
  --mount type=bind,src="$(pwd)/web",dst=/usr/share/nginx/html,readonly \
  nginx:1.30-alpine
curl -s http://localhost:8080 | grep '<h1>'
sed -i.bak 's|<h1>Brújula</h1>|<h1>Brújula: ofertas de invierno</h1>|' web/index.html
curl -s http://localhost:8080 | grep '<h1>'
docker exec portada touch /usr/share/nginx/html/prueba

# === Cuando la carpeta de origen no existe ===

docker run --rm --mount type=bind,src="$(pwd)/informes",dst=/salida alpine:3 ls /salida
echo "código: $?"
docker run --rm -v "$(pwd)/fotos:/salida" alpine:3 ls -a /salida
docker run --rm --mount type=bind,src="$(pwd)/informes",dst=/salida,bind-create-src \
  alpine:3 ls -a /salida
ls -ld fotos informes

# === El montaje tapa lo que había ===

docker run --rm nginx:1.30-alpine ls /usr/share/nginx/html
docker exec portada ls /usr/share/nginx/html

# === Permisos de los ficheros ===

mkdir salida
docker run --rm -v "$(pwd)/salida:/out" alpine:3 touch /out/como-root.txt
docker run --rm --user "$(id -u):$(id -g)" -v "$(pwd)/salida:/out" alpine:3 \
  touch /out/como-tu.txt
ls -ln salida
echo apunte >> salida/como-root.txt

# === tmpfs: temporales en memoria ===

docker run --rm --mount type=tmpfs,dst=/cache,tmpfs-size=16m alpine:3 df -h /cache
docker run --rm --tmpfs /cache:size=16m alpine:3 \
  sh -c 'dd if=/dev/zero of=/cache/f bs=1M count=32'
docker run --name efimero --tmpfs /cache alpine:3 \
  sh -c 'ls /cache /var/tmp; touch /cache/en-memoria /var/tmp/en-disco'
docker start -a efimero
