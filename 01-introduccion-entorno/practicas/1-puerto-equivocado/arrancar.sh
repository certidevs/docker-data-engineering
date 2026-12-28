#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
docker build -q -t practica-01-puerto:prueba .
docker run -d --rm --name practica-01-puerto \
  -p "127.0.0.1:${PUERTO_HOST:-8080}:9000" \
  practica-01-puerto:prueba
