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

TRABAJO="$(mktemp -d)"
trap 'docker rmi -f practica-04-cache:1 practica-04-cache:2 >/dev/null 2>&1; rm -rf "$TRABAJO"; [ -n "$LIMPIO" ] && rm -rf "$LIMPIO"' EXIT
cp -a "$DIR"/. "$TRABAJO"/
docker build --progress=plain -t practica-04-cache:1 "$TRABAJO" > /dev/null 2>&1 || fallo "no se ha podido construir la primera vez"
printf '\n# cambio de prueba %s\n' "$(date +%s%N)" >> "$TRABAJO/app.py"
SALIDA2="$(docker build --progress=plain -t practica-04-cache:2 "$TRABAJO" 2>&1)" || fallo "no se ha podido construir la segunda vez"
if printf '%s' "$SALIDA2" | grep -A1 'pip install' | grep -q 'CACHED'; then
  echo "OK: la capa de dependencias sale de la caché al cambiar solo el código"
else
  fallo "la capa de dependencias se ha reconstruido al cambiar una línea de app.py: el orden de las instrucciones COPY y RUN no aprovecha la caché"
fi
