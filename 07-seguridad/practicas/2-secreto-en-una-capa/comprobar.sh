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

trap 'docker rmi -f practica-07-secreto:prueba >/dev/null 2>&1; [ -n "$LIMPIO" ] && rm -rf "$LIMPIO"' EXIT
CLAVE="$(cat "$DIR/clave.txt")"
grep -q -- '--mount=type=secret' "$DIR/Dockerfile" || fallo "el Dockerfile no usa un secreto de build: la clave sigue viajando en una capa de la imagen"
docker build --secret id=clave,src="$DIR/clave.txt" -t practica-07-secreto:prueba "$DIR" >/dev/null 2>&1 || fallo "no se ha podido construir la imagen con el secreto de build"
CONTENIDO="$(docker run --rm practica-07-secreto:prueba sh -c 'cat /clave.txt 2>/dev/null || cat /app/clave.txt 2>/dev/null || echo SIN_FICHERO')"
printf '%s' "$CONTENIDO" | grep -q "$CLAVE" && fallo "la clave de prueba ha quedado escrita en una capa de la imagen"
HISTORIAL="$(docker history --no-trunc practica-07-secreto:prueba)"
printf '%s' "$HISTORIAL" | grep -q "$CLAVE" && fallo "la clave aparece en el historial de la imagen"
echo "OK: la clave se usó durante la construcción y no queda en la imagen"
