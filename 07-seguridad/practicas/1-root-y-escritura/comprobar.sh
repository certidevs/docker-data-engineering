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

trap 'docker rm -f practica-07-root >/dev/null 2>&1; docker rmi -f practica-07-root:prueba >/dev/null 2>&1; [ -n "$LIMPIO" ] && rm -rf "$LIMPIO"' EXIT
PUERTO_HOST="$(puerto_libre)"
PUERTO_HOST="$PUERTO_HOST" bash "$DIR/arrancar.sh" >/dev/null || fallo "arrancar.sh no ha podido dejar el contenedor en marcha"
for _ in $(seq 1 15); do
  docker inspect -f '{{.State.Running}}' practica-07-root 2>/dev/null | grep -q true && break
  sleep 1
done
docker inspect -f '{{.State.Running}}' practica-07-root 2>/dev/null | grep -q true || fallo "el contenedor no está en marcha"
USUARIO="$(docker inspect -f '{{.Config.User}}' practica-07-root)"
[ -n "$USUARIO" ] && [ "$USUARIO" != "0" ] && [ "$USUARIO" != "root" ] || fallo "la aplicación corre como root (usuario: '${USUARIO:-sin definir}'): define un usuario sin privilegios en la imagen"
SOLO_LECTURA="$(docker inspect -f '{{.HostConfig.ReadonlyRootfs}}' practica-07-root)"
[ "$SOLO_LECTURA" = "true" ] || fallo "el sistema de ficheros del contenedor es escribible: arranca con el sistema de ficheros de solo lectura"
for _ in $(seq 1 15); do
  CODIGO="$(curl -s -o /dev/null -w '%{http_code}' "http://127.0.0.1:$PUERTO_HOST/" || true)"
  [ "$CODIGO" = "200" ] && break
  sleep 1
done
[ "$CODIGO" = "200" ] || fallo "la aplicación no responde con el sistema de ficheros de solo lectura"
echo "OK: la aplicación corre como $USUARIO con el sistema de ficheros de solo lectura"
