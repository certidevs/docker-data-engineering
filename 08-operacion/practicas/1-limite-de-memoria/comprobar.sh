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

trap 'docker compose -f "$DIR/compose.yaml" -p practica-08-memoria down -v --rmi local --remove-orphans >/dev/null 2>&1; [ -n "$LIMPIO" ] && rm -rf "$LIMPIO"' EXIT
CONFIG="$(docker compose -f "$DIR/compose.yaml" -p practica-08-memoria config 2>/dev/null)" || fallo "no se puede leer el compose.yaml"
printf '%s' "$CONFIG" | grep -qE 'memory: "?[0-9]+(m|M|MB)?' || fallo "no has puesto un límite de memoria en compose.yaml: el proceso puede comerse toda la RAM de la máquina"
docker compose -f "$DIR/compose.yaml" -p practica-08-memoria up -d --build >/dev/null || fallo "no se ha podido arrancar el servicio"
for _ in $(seq 1 45); do
  ESTADO="$(docker compose -f "$DIR/compose.yaml" -p practica-08-memoria ps -a -q comelona | xargs -r docker inspect -f '{{.State.Status}}' 2>/dev/null || echo ausente)"
  [ "$ESTADO" = "exited" ] && break
  sleep 1
done
[ "$ESTADO" = "exited" ] || fallo "el proceso sigue en marcha tras 45 segundos: el límite de memoria no lo ha parado"
INSPECCION="$(docker compose -f "$DIR/compose.yaml" -p practica-08-memoria ps -a -q comelona | xargs -r docker inspect -f '{{.State.OOMKilled}} {{.State.ExitCode}}' 2>/dev/null || echo 'sin inspeccion')"
OOM="$(printf '%s' "$INSPECCION" | awk '{print $1}')"
CODIGO="$(printf '%s' "$INSPECCION" | awk '{print $2}')"
[ "$OOM" = "true" ] || fallo "el contenedor ha terminado pero no por falta de memoria (OOMKilled: $OOM, código: $CODIGO)"
[ "$CODIGO" = "137" ] || fallo "esperaba código de salida 137 al ser matado por el límite de memoria y se ha obtenido $CODIGO"
echo "OK: el límite de memoria ha matado el proceso (OOMKilled, código 137)"
