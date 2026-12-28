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

trap 'docker compose -f "$DIR/compose.yaml" -p practica-10-agente down -v --rmi local --remove-orphans >/dev/null 2>&1; [ -n "$LIMPIO" ] && rm -rf "$LIMPIO"' EXIT

docker compose -f "$DIR/compose.yaml" -p practica-10-agente up -d >/dev/null || fallo "no se ha podido arrancar el agente"
sleep 2
docker compose -f "$DIR/compose.yaml" -p practica-10-agente exec -T agente cat /datos/archivo.txt 2>/dev/null | grep -q 'datos de la tienda' || fallo "el agente no ve la carpeta de datos en /datos (solo debe ver esa carpeta)"
if docker compose -f "$DIR/compose.yaml" -p practica-10-agente exec -T agente python -c "import os; os.open('/datos/nuevo.txt', os.O_WRONLY | os.O_CREAT)" >/dev/null 2>&1; then
  fallo "el agente puede escribir en /datos: la carpeta debe montarse de solo lectura"
fi
if docker compose -f "$DIR/compose.yaml" -p practica-10-agente exec -T agente python -c "import socket; socket.create_connection(('8.8.8.8', 53), timeout=3)" >/dev/null 2>&1; then
  fallo "el agente puede salir a internet: su red debe ser interna"
fi
ID="$(docker compose -f "$DIR/compose.yaml" -p practica-10-agente ps -q agente)"
MONTAJES="$(docker inspect -f '{{json .Mounts}}' "$ID")"
NUMERO="$(printf '%s' "$MONTAJES" | python3 -c 'import json, sys; print(len(json.load(sys.stdin)))')"
[ "$NUMERO" = "1" ] || fallo "el agente tiene $NUMERO montajes: solo debe ver la carpeta de datos"
printf '%s' "$MONTAJES" | grep -q '"RW":false' || fallo "el único montaje del agente no es de solo lectura"
echo "OK: el agente ve solo /datos, en solo lectura, sin salida a internet"
