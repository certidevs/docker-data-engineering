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

trap 'docker compose -f "$DIR/compose.yaml" -p practica-10-modelo down -v --rmi local --remove-orphans >/dev/null 2>&1; [ -n "$LIMPIO" ] && rm -rf "$LIMPIO"' EXIT

docker compose -f "$DIR/compose.yaml" -p practica-10-modelo up -d --build >/dev/null || fallo "no se ha podido arrancar el proyecto"
for _ in $(seq 1 45); do
  ESTADO="$(docker compose -f "$DIR/compose.yaml" -p practica-10-modelo ps -a -q cliente | xargs -r docker inspect -f '{{.State.Status}}' 2>/dev/null || echo ausente)"
  [ "$ESTADO" = "exited" ] && break
  sleep 1
done
[ "$ESTADO" = "exited" ] || fallo "el cliente sigue en marcha: no ha terminado de consultar al modelo"
CODIGO="$(docker compose -f "$DIR/compose.yaml" -p practica-10-modelo ps -a -q cliente | xargs -r docker inspect -f '{{.State.ExitCode}}' 2>/dev/null || echo sin-inspeccion)"
docker compose -f "$DIR/compose.yaml" -p practica-10-modelo logs cliente 2>/dev/null | grep -q 'respuesta recibida' || fallo "el cliente no ha recibido respuesta del modelo (código de salida: $CODIGO): arranca antes de que el modelo esté listo"
[ "$CODIGO" = "0" ] || fallo "el cliente ha salido con código $CODIGO"
echo "OK: el cliente recibe la respuesta cuando el modelo está listo"
