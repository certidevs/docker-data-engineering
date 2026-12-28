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

export PUERTO_BASE="$(puerto_libre)"
export PUERTO_DEV="$(puerto_libre)"
TRABAJO="$(mktemp -d)"
trap 'docker compose -f "$TRABAJO/compose.yaml" -f "$TRABAJO/compose.dev.yaml" -p practica-06-desarrollo down -v --rmi local --remove-orphans >/dev/null 2>&1; docker rmi -f practica-06-desarrollo-api:1 practica-06-desarrollo-api >/dev/null 2>&1; rm -rf "$TRABAJO"; [ -n "$LIMPIO" ] && rm -rf "$LIMPIO"' EXIT
cp -a "$DIR"/. "$TRABAJO"/
grep -qE '^[[:space:]]+(build|image):' "$TRABAJO/compose.dev.yaml" && fallo "compose.dev.yaml repite build o image del fichero base: un fichero de desarrollo solo debe añadir lo que cambia"
CONFIG="$(docker compose -f "$TRABAJO/compose.yaml" -f "$TRABAJO/compose.dev.yaml" -p practica-06-desarrollo config 2>/dev/null)" || fallo "no se puede combinar compose.yaml y compose.dev.yaml"
printf '%s' "$CONFIG" | grep -q "published: \"$PUERTO_BASE\"" || fallo "al combinar los ficheros se ha perdido el puerto 8000 del fichero base"
printf '%s' "$CONFIG" | grep -q "published: \"$PUERTO_DEV\"" || fallo "el fichero de desarrollo no añade el puerto 8001"
printf '%s' "$CONFIG" | grep -q 'type: bind' || fallo "el fichero de desarrollo no monta el código en local: no habrá recarga al editar"
docker compose -f "$TRABAJO/compose.yaml" -f "$TRABAJO/compose.dev.yaml" -p practica-06-desarrollo up -d --build >/dev/null || fallo "no se ha podido arrancar el proyecto de desarrollo"
for _ in $(seq 1 20); do
  CODIGO="$(curl -s -o /dev/null -w '%{http_code}' "http://127.0.0.1:$PUERTO_DEV/" || true)"
  [ "$CODIGO" = "200" ] && break
  sleep 1
done
[ "$CODIGO" = "200" ] || fallo "la API no responde en el puerto de desarrollo $PUERTO_DEV"
PRIMERO="$(curl -s "http://127.0.0.1:$PUERTO_DEV/")"
[ "$PRIMERO" = "version 1" ] || fallo "se esperaba 'version 1' y se ha recibido '$PRIMERO'"
printf 'version 2\n' > "$TRABAJO/mensaje.txt"
SEGUNDO="$(curl -s "http://127.0.0.1:$PUERTO_DEV/")"
[ "$SEGUNDO" = "version 2" ] || fallo "al editar mensaje.txt en local sigue saliendo '$SEGUNDO': el fichero no está montado, no hay recarga"
echo "OK: desarrollo con el código montado y un puerto extra, sin repetir el fichero base"
