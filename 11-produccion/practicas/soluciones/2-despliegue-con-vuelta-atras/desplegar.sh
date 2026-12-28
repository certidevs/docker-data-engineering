#!/usr/bin/env bash
set -uo pipefail
cd "$(dirname "$0")"
VERSION="${1:?Uso: desplegar.sh <version>}"
docker build -q -t "practica-11-despliegue:$VERSION" --build-arg VERSION="$VERSION" .
ANTERIOR="$(docker inspect -f '{{.Config.Image}}' practica-11-despliegue 2>/dev/null || true)"
docker rm -f practica-11-despliegue >/dev/null 2>&1 || true
docker run -d --name practica-11-despliegue \
  -p "127.0.0.1:${PUERTO_HOST:-8080}:8000" \
  "practica-11-despliegue:$VERSION" >/dev/null
for _ in $(seq 1 10); do
  CODIGO="$(curl -s -o /dev/null -w '%{http_code}' "http://127.0.0.1:${PUERTO_HOST:-8080}/" || true)"
  [ "$CODIGO" = "200" ] && { echo "desplegada la versión $VERSION"; exit 0; }
  sleep 1
done
echo "la versión $VERSION no ha pasado el healthcheck" >&2
if [ -n "$ANTERIOR" ]; then
  docker rm -f practica-11-despliegue >/dev/null 2>&1 || true
  docker run -d --name practica-11-despliegue \
    -p "127.0.0.1:${PUERTO_HOST:-8080}:8000" "$ANTERIOR" >/dev/null
  echo "vuelta atrás a $ANTERIOR" >&2
fi
exit 1
