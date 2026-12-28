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

trap 'docker rm -f practica-09-bloqueo practica-09-puerto >/dev/null 2>&1; [ -n "$LIMPIO" ] && rm -rf "$LIMPIO"' EXIT
docker run -d --name practica-09-bloqueo -p "127.0.0.1:5432:5432" alpine:3.23 sleep 300 >/dev/null 2>&1 || true
python3 -c 'import socket; s = socket.socket(); s.settimeout(2); raise SystemExit(0 if s.connect_ex(("127.0.0.1", 5432)) == 0 else 1)' || fallo "no se ha podido ocupar el puerto 5432 para la prueba"
SALIDA="$(python3 "$DIR/prueba.py" 2>&1)" || fallo "prueba.py ha fallado con el puerto 5432 ocupado: $SALIDA"
printf '%s' "$SALIDA" | grep -q 'la base de datos responde' || fallo "prueba.py no ha confirmado la conexión: $SALIDA"
echo "OK: la prueba usa un puerto libre aunque el 5432 esté ocupado"
