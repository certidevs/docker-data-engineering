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

REGISTRO="127.0.0.1:$(puerto_libre)"
export REGISTRO
ID_REGISTRO="$(docker run -d --rm -p "$REGISTRO:5000" registry:3)" || fallo "no se ha podido arrancar el registro local"
trap 'docker rm -f "$ID_REGISTRO" >/dev/null 2>&1; docker rmi -f "$REGISTRO/brujula-web:1" "$REGISTRO/brujula-web:v1.0" >/dev/null 2>&1; [ -n "$LIMPIO" ] && rm -rf "$LIMPIO"' EXIT
for _ in $(seq 1 20); do
  curl -sf "http://$REGISTRO/v2/" >/dev/null 2>&1 && break
  sleep 1
done
curl -sf "http://$REGISTRO/v2/" >/dev/null 2>&1 || fallo "el registro local no responde"
REGISTRO="$REGISTRO" bash "$DIR/subir.sh" >/dev/null || fallo "subir.sh no ha podido subir la imagen al registro"
for etiqueta in 1 v1.0; do
  docker pull -q "$REGISTRO/brujula-web:$etiqueta" >/dev/null || fallo "la etiqueta $etiqueta no está en el registro"
done
D1="$(docker image inspect -f '{{index .RepoDigests 0}}' "$REGISTRO/brujula-web:1" | cut -d@ -f2)"
D2="$(docker image inspect -f '{{index .RepoDigests 0}}' "$REGISTRO/brujula-web:v1.0" | cut -d@ -f2)"
[ -n "$D1" ] && [ "$D1" = "$D2" ] || fallo "las etiquetas 1 y v1.0 tienen digests distintos (o una falta): una misma imagen debe publicarse con las dos etiquetas"
echo "OK: las etiquetas 1 y v1.0 apuntan al mismo digest $D1"
