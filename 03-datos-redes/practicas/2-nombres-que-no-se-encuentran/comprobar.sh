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

trap 'docker compose -f "$DIR/compose.yaml" -p practica-03-nombres down -v --rmi local --remove-orphans >/dev/null 2>&1; [ -n "$LIMPIO" ] && rm -rf "$LIMPIO"' EXIT

docker compose -f "$DIR/compose.yaml" -p practica-03-nombres up -d --build >/dev/null || fallo "no se ha podido arrancar el proyecto"
for _ in $(seq 1 20); do
  docker compose -f "$DIR/compose.yaml" -p practica-03-nombres logs web 2>/dev/null | grep -q 'Conexión con bd establecida' && break
  sleep 1
done
docker compose -f "$DIR/compose.yaml" -p practica-03-nombres logs web 2>/dev/null | grep -q 'Conexión con bd establecida' || fallo "web no se encuentra con bd por su nombre: están en redes distintas y el nombre no resuelve"
ESTADO="$(docker compose -f "$DIR/compose.yaml" -p practica-03-nombres ps -q web | xargs -r docker inspect -f '{{.State.Status}}' 2>/dev/null || echo ausente)"
[ "$ESTADO" = "running" ] || fallo "el servicio web no está en marcha (estado: $ESTADO)"
echo "OK: web se encuentra con bd por su nombre de servicio"
