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

trap 'docker compose -f "$DIR/compose.yaml" -p practica-03-pedidos down -v --rmi local --remove-orphans >/dev/null 2>&1; [ -n "$LIMPIO" ] && rm -rf "$LIMPIO"' EXIT
export PUERTO_HOST="$(puerto_libre)"
espera_db() {
  for _ in $(seq 1 30); do
    docker compose -f "$DIR/compose.yaml" -p practica-03-pedidos exec -T db psql -v ON_ERROR_STOP=1 -U brujula -d tienda -tAc 'SELECT 1' >/dev/null 2>&1 && return 0
    sleep 1
  done
  return 1
}
docker compose -f "$DIR/compose.yaml" -p practica-03-pedidos up -d >/dev/null || fallo "no se ha podido arrancar la base de datos"
espera_db || fallo "la base de datos no acepta conexiones"
docker compose -f "$DIR/compose.yaml" -p practica-03-pedidos exec -T db psql -v ON_ERROR_STOP=1 -U brujula -d tienda -c "CREATE TABLE IF NOT EXISTS pedidos (id serial PRIMARY KEY, nombre text);" >/dev/null || fallo "no se ha podido crear la tabla pedidos"
docker compose -f "$DIR/compose.yaml" -p practica-03-pedidos exec -T db psql -v ON_ERROR_STOP=1 -U brujula -d tienda -c "INSERT INTO pedidos (nombre) VALUES ('pedido de prueba');" >/dev/null || fallo "no se ha podido insertar el pedido"
docker compose -f "$DIR/compose.yaml" -p practica-03-pedidos down >/dev/null || fallo "no se ha podido parar el servicio"
docker compose -f "$DIR/compose.yaml" -p practica-03-pedidos up -d >/dev/null || fallo "no se ha podido volver a arrancar la base de datos"
espera_db || fallo "la base de datos no acepta conexiones tras recrearla"
NUMERO="$(docker compose -f "$DIR/compose.yaml" -p practica-03-pedidos exec -T db psql -U brujula -d tienda -tAc "SELECT count(*) FROM pedidos;" 2>/dev/null | tr -d ' ')"
NUMERO="${NUMERO:-sin tabla}"
[ "$NUMERO" = "1" ] || fallo "tras recrear el contenedor quedan $NUMERO pedidos: los datos viven en la capa del contenedor y se pierden"
echo "OK: el pedido sobrevive a la recreación del contenedor"
