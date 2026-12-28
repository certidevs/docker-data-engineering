#!/usr/bin/env bash
# Tokens, organizaciones y límites en Docker Hub: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Usar el token ===

docker login -u tu-usuario

echo "$DOCKERHUB_TOKEN" | docker login -u tu-usuario --password-stdin

# === Dónde queda guardada la sesión ===

mkdir auth
docker run --rm --entrypoint htpasswd httpd:2 -Bbn alumno clave-de-ejemplo > auth/htpasswd
docker run -d --name registro-auth -p 127.0.0.1:5002:5000 -v "$PWD/auth:/auth" \
  -e REGISTRY_AUTH=htpasswd -e REGISTRY_AUTH_HTPASSWD_REALM="Registro local" \
  -e REGISTRY_AUTH_HTPASSWD_PATH=/auth/htpasswd registry:3

echo 'clave-de-ejemplo' | docker login localhost:5002 -u alumno --password-stdin
jq .auths ~/.docker/config.json
jq -r '.auths["localhost:5002"].auth' ~/.docker/config.json | base64 -d; echo
docker logout localhost:5002
docker rm -f registro-auth

# === Tokens de organización ===

docker login -u miempresa

# === Límites de descarga ===

TOKEN=$(curl -s "https://auth.docker.io/token?service=registry.docker.io&scope=repository:ratelimitpreview/test:pull" | jq -r .token)
curl -sI -H "Authorization: Bearer $TOKEN" \
  https://registry-1.docker.io/v2/ratelimitpreview/test/manifests/latest | grep -i "^ratelimit"

# === Tu turno ===

docker pull alpine:3.23
docker tag alpine:3.23 tu-usuario/prueba:1
docker push tu-usuario/prueba:1
