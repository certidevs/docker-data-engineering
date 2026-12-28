#!/usr/bin/env bash
# Publicar imágenes en Docker Hub: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Encontrar imágenes fiables ===

docker search --filter is-official=true nginx
docker pull alpine:3.23

docker image inspect alpine:3.23 --format "{{index .RepoDigests 0}}"
docker buildx imagetools inspect alpine:3.23 | grep -E "^Digest|Platform: +linux"

# === Construir la portada ===

docker build -t brujula-web:1.0 .

# === Publicar sin tu usuario falla ===

docker push brujula-web:1.0 2>&1 | grep -E "refers|denied"

# === Publicar en un registro de tu equipo ===

docker run -d --name registro -p 127.0.0.1:5001:5000 registry:3

docker tag brujula-web:1.0 localhost:5001/brujula-web:1.0
docker push localhost:5001/brujula-web:1.0
curl http://localhost:5001/v2/brujula-web/tags/list

# === Descargarla y comprobar que es la misma ===

docker image rm brujula-web:1.0 localhost:5001/brujula-web:1.0
docker pull -q localhost:5001/brujula-web:1.0
docker image inspect localhost:5001/brujula-web:1.0 --format "{{index .RepoDigests 0}}"
docker run -d --name portada -p 127.0.0.1:8081:80 localhost:5001/brujula-web:1.0

curl -s http://localhost:8081 | grep "<h1>"

# === Publicarla en Docker Hub ===

# En tu equipo
docker login
# En un servidor o en la integración continua
echo "$DOCKERHUB_TOKEN" | docker login -u tu-usuario --password-stdin

docker tag localhost:5001/brujula-web:1.0 tu-usuario/brujula-web:1.0
docker push tu-usuario/brujula-web:1.0

# === Lo que Docker Hub enseña de tu imagen ===

docker buildx imagetools inspect localhost:5001/brujula-web:1.0

docker buildx build --sbom=true --provenance=mode=max \
  -t tu-usuario/brujula-web:1.0 --push .
docker logout
