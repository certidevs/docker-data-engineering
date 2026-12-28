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

trap 'docker rm -f practica-02-sigterm >/dev/null 2>&1; docker rmi -f practica-02-sigterm:prueba >/dev/null 2>&1; [ -n "$LIMPIO" ] && rm -rf "$LIMPIO"' EXIT

docker build -q -t practica-02-sigterm:prueba "$DIR" || fallo "no se ha podido construir la imagen"
docker run -d --name practica-02-sigterm practica-02-sigterm:prueba >/dev/null || fallo "no se ha podido arrancar el contenedor"
for _ in $(seq 1 15); do
  docker logs practica-02-sigterm 2>&1 | grep -q 'Trabajando' && break
  sleep 1
done
docker logs practica-02-sigterm 2>&1 | grep -q 'Trabajando' || fallo "el contenedor no ha empezado a trabajar"
INICIO=$(date +%s)
docker stop -t 3 practica-02-sigterm >/dev/null || fallo "docker stop no ha terminado el contenedor"
FIN=$(date +%s)
CODIGO="$(docker inspect -f '{{.State.ExitCode}}' practica-02-sigterm 2>/dev/null || echo sin-inspeccion)"
REGISTROS="$(docker logs practica-02-sigterm 2>&1 || true)"
printf '%s' "$REGISTROS" | grep -q 'Terminando limpiamente' || fallo "al parar el contenedor no se ha registrado una terminación limpia (código de salida: $CODIGO)"
[ "$CODIGO" = "0" ] || fallo "el contenedor no ha salido con código 0 (código: $CODIGO); al ignorar SIGTERM Docker lo mata con SIGKILL"
echo "OK: el contenedor ha terminado limpiamente en $((FIN - INICIO)) segundos"
