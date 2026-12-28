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

trap 'docker compose -f "$DIR/compose.yaml" -p practica-08-rotacion down -v --rmi local --remove-orphans >/dev/null 2>&1; [ -n "$LIMPIO" ] && rm -rf "$LIMPIO"' EXIT
CONFIG="$(docker compose -f "$DIR/compose.yaml" -p practica-08-rotacion config 2>/dev/null)" || fallo "no se puede leer el compose.yaml"
printf '%s' "$CONFIG" | grep -q 'max-size:' || fallo "el servicio no limita el tamaño de sus registros: crecerá sin fin"
printf '%s' "$CONFIG" | grep -q 'max-file:' || fallo "el servicio no limita el número de ficheros de registro: crecerá sin fin"
docker compose -f "$DIR/compose.yaml" -p practica-08-rotacion up -d --build >/dev/null || fallo "no se ha podido arrancar el servicio"
sleep 3
ID="$(docker compose -f "$DIR/compose.yaml" -p practica-08-rotacion ps -q logger)"
[ -n "$ID" ] || fallo "el servicio logger no está en marcha"
CONFIG_LOG="$(docker inspect -f '{{json .HostConfig.LogConfig}}' "$ID")"
printf '%s' "$CONFIG_LOG" | grep -q '"Type":"json-file"' || fallo "el controlador de registros no es json-file: $CONFIG_LOG"
printf '%s' "$CONFIG_LOG" | grep -q '"max-size"' || fallo "el contenedor no tiene max-size en su configuración de registros"
printf '%s' "$CONFIG_LOG" | grep -q '"max-file"' || fallo "el contenedor no tiene max-file en su configuración de registros"
echo "OK: los registros rotan según $CONFIG_LOG"
