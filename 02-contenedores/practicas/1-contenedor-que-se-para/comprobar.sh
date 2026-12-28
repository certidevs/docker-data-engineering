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

trap 'docker rm -f practica-02-para >/dev/null 2>&1; docker rmi -f practica-02-para:prueba >/dev/null 2>&1; [ -n "$LIMPIO" ] && rm -rf "$LIMPIO"' EXIT

docker build -q -t practica-02-para:prueba "$DIR" || fallo "no se ha podido construir la imagen"
docker run -d --rm --name practica-02-para practica-02-para:prueba >/dev/null || fallo "no se ha podido arrancar el contenedor"
sleep 4
ESTADO="$(docker inspect -f '{{.State.Status}}' practica-02-para 2>/dev/null || echo ausente)"
[ "$ESTADO" = "running" ] || fallo "el contenedor se ha parado solo (estado: $ESTADO); un proceso que termina cierra el contenedor"
REGISTROS="$(docker logs practica-02-para 2>&1 || true)"
LINES="$(printf '%s' "$REGISTROS" | grep -c 'Procesando el lote' || true)"
[ "$LINES" -ge 2 ] || fallo "solo se han registrado $LINES lotes en 4 segundos: el trabajo no sigue en marcha"
echo "OK: el contenedor sigue en marcha y procesa lotes"
