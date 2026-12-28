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

export PUERTO_HOST="$(puerto_libre)"
trap 'docker compose -f "$DIR/compose.yaml" -p practica-11-proxy down -v --rmi local --remove-orphans >/dev/null 2>&1; [ -n "$LIMPIO" ] && rm -rf "$LIMPIO"' EXIT

docker compose -f "$DIR/compose.yaml" -p practica-11-proxy up -d --build >/dev/null || fallo "no se ha podido arrancar el proyecto"
CODIGO="000"
for _ in $(seq 1 25); do
  CODIGO="$(curl -s -o /dev/null -w '%{http_code}' "http://127.0.0.1:$PUERTO_HOST/" || true)"
  [ "$CODIGO" = "200" ] && break
  sleep 1
done
[ "$CODIGO" = "200" ] || fallo "el proxy responde $CODIGO en lugar de 200: apunta a localhost, que dentro del contenedor es el propio proxy"
CUERPO="$(curl -s "http://127.0.0.1:$PUERTO_HOST/")"
[ "$CUERPO" = "API de Brújula" ] || fallo "el proxy responde pero el contenido no es el de la API: $CUERPO"
echo "OK: el proxy reenvía a la API por la red de Compose"
