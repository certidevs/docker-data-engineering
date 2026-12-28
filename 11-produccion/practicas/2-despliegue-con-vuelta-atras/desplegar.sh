#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
VERSION="${1:?Uso: desplegar.sh <version>}"
docker build -q -t "practica-11-despliegue:$VERSION" --build-arg VERSION="$VERSION" .
docker rm -f practica-11-despliegue >/dev/null 2>&1 || true
docker run -d --name practica-11-despliegue \
  -p "127.0.0.1:${PUERTO_HOST:-8080}:8000" \
  "practica-11-despliegue:$VERSION" >/dev/null
echo "desplegada la versión $VERSION"
