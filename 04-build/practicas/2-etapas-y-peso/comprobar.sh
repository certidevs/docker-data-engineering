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

trap 'docker rmi -f practica-04-etapas:prueba >/dev/null 2>&1; [ -n "$LIMPIO" ] && rm -rf "$LIMPIO"' EXIT
docker build -q -t practica-04-etapas:prueba "$DIR" || fallo "no se ha podido construir la imagen"
NUMERO_ETAPAS="$(grep -c '^FROM ' "$DIR/Dockerfile")"
[ "$NUMERO_ETAPAS" -ge 2 ] || fallo "el Dockerfile tiene $NUMERO_ETAPAS etapa: hay que separar la compilación de la imagen final"
TAMANO="$(docker image inspect -f '{{.Size}}' practica-04-etapas:prueba)"
LIMITE=200000000
[ "$TAMANO" -lt "$LIMITE" ] || fallo "la imagen pesa $((TAMANO / 1000000)) MB: debe quedar por debajo de 200 MB sin herramientas de compilación"
ID="$(docker run -d --rm -p "127.0.0.1:$(puerto_libre):8000" practica-04-etapas:prueba)" || fallo "no se ha podido arrancar la imagen final"
trap 'docker rm -f "$ID" >/dev/null 2>&1; docker rmi -f practica-04-etapas:prueba >/dev/null 2>&1; [ -n "$LIMPIO" ] && rm -rf "$LIMPIO"' EXIT
PUERTO="$(docker port "$ID" 8000/tcp | sed 's/127.0.0.1://;s/.*://')"
for _ in $(seq 1 20); do
  CODIGO="$(curl -s -o /dev/null -w '%{http_code}' "http://127.0.0.1:$PUERTO/" || true)"
  [ "$CODIGO" = "200" ] && break
  sleep 1
done
[ "$CODIGO" = "200" ] || fallo "la imagen final no sirve la aplicación (código: ${CODIGO:-sin respuesta}); falta algo que la etapa de compilación dejó fuera"
echo "OK: $NUMERO_ETAPAS etapas, $((TAMANO / 1000000)) MB y la aplicación responde"
