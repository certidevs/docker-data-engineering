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

trap 'docker rm -f practica-01-digest >/dev/null 2>&1; [ -n "$LIMPIO" ] && rm -rf "$LIMPIO"' EXIT

bash "$DIR/arrancar.sh" >/dev/null || fallo "arrancar.sh no ha podido dejar el contenedor en marcha"
for _ in $(seq 1 10); do
  docker inspect -f '{{.State.Running}}' practica-01-digest 2>/dev/null | grep -q true && break
  sleep 1
done
docker inspect -f '{{.State.Running}}' practica-01-digest 2>/dev/null | grep -q true || fallo "el contenedor no está en marcha"
IMAGEN="$(docker inspect -f '{{.Config.Image}}' practica-01-digest)"
case "$IMAGEN" in
  *@sha256:*) ;;
  *) fallo "arrancas con la etiqueta $IMAGEN, que puede cambiar de contenido sin avisar: usa la imagen fijada por digest" ;;
esac
DIGEST_LOCAL="$(docker image inspect -f '{{index .RepoDigests 0}}' "$IMAGEN" 2>/dev/null || true)"
echo "$DIGEST_LOCAL" | grep -q '^python@sha256:[0-9a-f]\{64\}$' || fallo "la imagen $IMAGEN no tiene un digest publicado para python:3.14-slim"
echo "OK: el contenedor corre la imagen $DIGEST_LOCAL"
