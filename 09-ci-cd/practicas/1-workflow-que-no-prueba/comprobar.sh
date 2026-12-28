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

trap 'docker rmi -f practica-09-ci:prueba >/dev/null 2>&1; [ -n "$LIMPIO" ] && rm -rf "$LIMPIO"' EXIT
grep -rq 'prueba\.sh' "$DIR/.github/workflows/" || fallo "el workflow construye la imagen pero nunca la prueba: falta un paso que ejecute prueba.sh"
docker build -q -t practica-09-ci:prueba "$DIR" || fallo "no se ha podido construir la imagen"
bash "$DIR/prueba.sh" || fallo "prueba.sh, el mismo paso que debe ejecutar el workflow, ha fallado en local"
echo "OK: el workflow construye y prueba la imagen con prueba.sh"
