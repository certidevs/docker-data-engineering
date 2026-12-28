#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
docker build -q -t practica-07-root:prueba .
docker run -d --rm --name practica-07-root --read-only \
  -p "127.0.0.1:${PUERTO_HOST:-8080}:8000" \
  practica-07-root:prueba
