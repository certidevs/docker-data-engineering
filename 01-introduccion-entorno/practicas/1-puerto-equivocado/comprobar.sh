#!/usr/bin/env bash
set -u
ORIGEN="$(cd "$(dirname "$0")" && pwd)"
DIR="${1:-$ORIGEN}"
LIMPIO=""
if [ -f "$DIR/.solucion" ]; then
  SOLUCION="$DIR"
  DIR="$(mktemp -d)"
  LIMPIO="$DIR"
  cp -a "$ORIGEN"/. "$DIR"/
  find "$DIR" -name .solucion -delete
  cp -a "$SOLUCION"/. "$DIR"/
  find "$DIR" -name .solucion -delete
fi
fallo() { echo "FALLO: $*" >&2; exit 1; }
puerto_libre() {
  python3 -c 'import socket; s = socket.socket(); s.bind(("127.0.0.1", 0)); print(s.getsockname()[1]); s.close()'
}

trap 'docker rm -f practica-01-puerto >/dev/null 2>&1; docker rmi -f practica-01-puerto:prueba >/dev/null 2>&1; [ -n "$LIMPIO" ] && rm -rf "$LIMPIO"' EXIT

PUERTO_HOST="$(puerto_libre)"
export PUERTO_HOST
PUERTO_HOST="$PUERTO_HOST" bash "$DIR/arrancar.sh" >/dev/null || fallo "arrancar.sh no ha podido dejar el contenedor en marcha"
for _ in $(seq 1 20); do
  docker inspect -f '{{.State.Running}}' practica-01-puerto 2>/dev/null | grep -q true && break
  sleep 1
done
docker inspect -f '{{.State.Running}}' practica-01-puerto 2>/dev/null | grep -q true || fallo "el contenedor no está en marcha"
BINDINGS="$(docker inspect -f '{{json .NetworkSettings.Ports}}' practica-01-puerto)"
echo "$BINDINGS" | grep -q '"8000/tcp"' || fallo "el contenedor no publica el puerto 8000 de la aplicación (publica: $BINDINGS)"
for _ in $(seq 1 20); do
  CODIGO="$(curl -s -o /dev/null -w '%{http_code}' "http://127.0.0.1:$PUERTO_HOST/" || true)"
  [ "$CODIGO" = "200" ] && break
  sleep 1
done
[ "$CODIGO" = "200" ] || fallo "la aplicación no responde en http://127.0.0.1:$PUERTO_HOST/ (código: ${CODIGO:-sin respuesta})"
echo "OK: la aplicación responde por el puerto publicado en el host"
