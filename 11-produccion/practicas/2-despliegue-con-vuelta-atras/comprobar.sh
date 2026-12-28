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

export PUERTO_HOST="$(puerto_libre)"
trap 'docker rm -f practica-11-despliegue >/dev/null 2>&1; docker rmi -f practica-11-despliegue:1 practica-11-despliegue:2 practica-11-despliegue:anterior >/dev/null 2>&1; [ -n "$LIMPIO" ] && rm -rf "$LIMPIO"' EXIT

bash "$DIR/desplegar.sh" 1 >/dev/null || fallo "desplegar.sh no ha podido desplegar la versión 1"
for _ in $(seq 1 20); do
  CODIGO="$(curl -s -o /dev/null -w '%{http_code}' "http://127.0.0.1:$PUERTO_HOST/" || true)"
  [ "$CODIGO" = "200" ] && break
  sleep 1
done
[ "$CODIGO" = "200" ] || fallo "la versión 1 no responde 200 tras desplegarla"
bash "$DIR/desplegar.sh" 2 >/dev/null 2>&1
CODIGO_DESPLIEGUE=$?
for _ in $(seq 1 20); do
  CODIGO="$(curl -s -o /dev/null -w '%{http_code}' "http://127.0.0.1:$PUERTO_HOST/" || true)"
  CUERPO="$(curl -s "http://127.0.0.1:$PUERTO_HOST/" || true)"
  [ "$CODIGO" = "200" ] && [ "$CUERPO" = "version 1" ] && break
  sleep 1
done
[ "$CODIGO" = "200" ] && [ "$CUERPO" = "version 1" ] || fallo "tras desplegar la versión 2 rota, el servicio responde $CODIGO ($CUERPO): no hay vuelta atrás si la nueva versión no pasa el healthcheck"
[ "$CODIGO_DESPLIEGUE" -ne 0 ] || fallo "desplegar.sh ha declarado éxito con una versión rota: debe fallar y volver a la versión anterior"
echo "OK: la versión rota se detecta y el servicio vuelve a la versión 1"
