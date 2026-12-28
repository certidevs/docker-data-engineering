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
trap 'docker rm -f "$ID_REGISTRO" >/dev/null 2>&1; docker rmi -f "$REGISTRO/brujula-web:multi" >/dev/null 2>&1; [ -n "$LIMPIO" ] && rm -rf "$LIMPIO"' EXIT
for _ in $(seq 1 20); do
  curl -sf "http://$REGISTRO/v2/" >/dev/null 2>&1 && break
  sleep 1
done
curl -sf "http://$REGISTRO/v2/" >/dev/null 2>&1 || fallo "el registro local no responde"
REGISTRO="$REGISTRO" bash "$DIR/subir.sh" >/dev/null || fallo "subir.sh no ha podido subir la imagen multi-plataforma"
SALIDA="$(docker buildx imagetools inspect "$REGISTRO/brujula-web:multi" 2>&1)" || fallo "no se puede inspeccionar el manifiesto multi-plataforma en el registro"
printf '%s' "$SALIDA" | grep -q 'Platform:.*linux/amd64' || fallo "el manifiesto no incluye linux/amd64: solo se ha construido para una plataforma"
printf '%s' "$SALIDA" | grep -q 'Platform:.*linux/arm64' || fallo "el manifiesto no incluye linux/arm64"
echo "OK: el registro guarda la imagen para linux/amd64 y linux/arm64"
