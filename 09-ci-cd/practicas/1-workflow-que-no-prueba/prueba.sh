#!/usr/bin/env bash
set -euo pipefail
PUERTO="$(python3 -c 'import socket; s = socket.socket(); s.bind(("127.0.0.1", 0)); print(s.getsockname()[1]); s.close()')"
ID="$(docker run -d --rm -p "127.0.0.1:$PUERTO:8000" practica-09-ci:prueba)"
trap 'docker rm -f "$ID" >/dev/null 2>&1' EXIT
for _ in $(seq 1 20); do
  CODIGO="$(curl -s -o /dev/null -w '%{http_code}' "http://127.0.0.1:$PUERTO/" || true)"
  [ "$CODIGO" = "200" ] && break
  sleep 1
done
[ "$CODIGO" = "200" ] || { echo "la imagen no responde en el puerto 8000" >&2; exit 1; }
CUERPO="$(curl -s "http://127.0.0.1:$PUERTO/")"
[ "$CUERPO" = "API de Brújula" ] || { echo "respuesta inesperada: $CUERPO" >&2; exit 1; }
echo "la imagen sirve la API de Brújula"
