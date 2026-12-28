#!/usr/bin/env bash
# Registry privado de contenedores: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Prepara una imagen ===

docker build -t brujula-web:1.0 .

# === Arranca el registro ===

docker run -d -p 127.0.0.1:5001:5000 --name registro \
  -v datos-registro:/var/lib/registry registry:3

docker tag brujula-web:1.0 localhost:5001/brujula-web:1.0
docker push -q localhost:5001/brujula-web:1.0
curl http://localhost:5001/v2/_catalog
curl http://localhost:5001/v2/brujula-web/tags/list

# === Por qué falla fuera de localhost ===

IP=$(docker inspect registro --format '{{.NetworkSettings.Networks.bridge.IPAddress}}')
docker tag brujula-web:1.0 $IP:5000/brujula-web:1.0
docker push -q $IP:5000/brujula-web:1.0

docker tag brujula-web:1.0 host.docker.internal:5001/brujula-web:1.0
docker push -q host.docker.internal:5001/brujula-web:1.0

# === La trampa de insecure-registries ===

docker info 2>/dev/null | grep -A1 "Insecure Registries"
docker push -q localhost:5001/brujula-web:1.0

# === Añade un certificado ===

docker run --rm -v "$PWD/certs:/certs" --entrypoint openssl python:3.14-slim \
  req -x509 -newkey rsa:4096 -sha256 -nodes -days 30 \
  -keyout /certs/registro.key -out /certs/registro.crt \
  -subj "/CN=registro.interno" -addext "subjectAltName=DNS:registro.interno"

docker run -d --name registro-tls -p 127.0.0.1:5443:5000 -v "$PWD/certs:/certs:ro" \
  -e REGISTRY_HTTP_TLS_CERTIFICATE=/certs/registro.crt \
  -e REGISTRY_HTTP_TLS_KEY=/certs/registro.key registry:3

docker tag brujula-web:1.0 registro.interno:5443/brujula-web:1.0
docker push -q registro.interno:5443/brujula-web:1.0

sudo mkdir -p /etc/docker/certs.d/registro.interno:5443
sudo cp certs/registro.crt /etc/docker/certs.d/registro.interno:5443/ca.crt

# === Exige usuario y contraseña ===

mkdir -p auth
docker run --rm --entrypoint htpasswd httpd:2 -Bbn alumno clave-de-ejemplo > auth/htpasswd
docker run -d --name registro-auth -p 127.0.0.1:5002:5000 -v "$PWD/auth:/auth" \
  -e REGISTRY_AUTH=htpasswd \
  -e REGISTRY_AUTH_HTPASSWD_REALM="Registro local" \
  -e REGISTRY_AUTH_HTPASSWD_PATH=/auth/htpasswd registry:3

docker tag brujula-web:1.0 localhost:5002/brujula-web:1.0
docker push -q localhost:5002/brujula-web:1.0
echo 'clave-de-ejemplo' | docker login localhost:5002 -u alumno --password-stdin
docker push -q localhost:5002/brujula-web:1.0

# === Borra imágenes y libera espacio ===

curl -sI -H 'Accept: application/vnd.oci.image.index.v1+json' \
  http://localhost:5001/v2/brujula-web/manifests/1.0 | grep -i docker-content-digest
curl -i -X DELETE http://localhost:5001/v2/brujula-web/manifests/<digest>

docker exec registro bin/registry garbage-collect --delete-untagged \
  /etc/distribution/config.yml
