#!/usr/bin/env bash
# BuildKit: caché, secretos y SSH: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Caché de paquetes ===

echo 'flask==3.1.3' > requirements.txt
docker build -t cache:1 .
echo 'requests==2.32.5' >> requirements.txt
docker build --progress=plain -t cache:2 . 2>&1 | grep -E '(Using cached|Downloading).*whl '

# === Un token que no se guarda ===

echo 'token-de-ejemplo-1' > token.txt
docker build --progress=plain --secret id=api_token,src=token.txt \
  -f Dockerfile.secreto -t secreto:1 . 2>&1 | grep -E '^#[0-9]+ [0-9.]+ (Token|En el)'
docker run --rm secreto:1 cat /run/secrets/api_token
docker history --no-trunc --format '{{.CreatedBy}}' secreto:1 | grep -i token

# === Si olvidas el secreto ===

docker build --no-cache -f Dockerfile.secreto . 2>&1 | tail -3

# === Una clave SSH prestada ===

ssh-keygen -t ed25519 -N '' -C clave-de-demo -f clave_demo
docker build --progress=plain --no-cache --ssh default=clave_demo \
  -f Dockerfile.ssh . 2>&1 | grep SHA256

# === Llevar la caché a otra máquina ===

docker buildx build --cache-to type=local,dest=../cache-brujula,mode=max -t cache:ci .
docker builder prune -af
docker buildx build --progress=plain --cache-from type=local,src=../cache-brujula \
  -t cache:ci . 2>&1 | grep -E 'importing|CACHED|\] (WORKDIR|COPY|RUN)'

# === Tu turno ===

docker build --progress=plain --secret id=api_token,src=token.txt \
  -f Dockerfile.secreto -t secreto:1 .
docker build --progress=plain --no-cache --secret id=api_token,src=token.txt \
  -f Dockerfile.secreto -t secreto:1 .
docker history --no-trunc --format '{{.CreatedBy}}' secreto:1
