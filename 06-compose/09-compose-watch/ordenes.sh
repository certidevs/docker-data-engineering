#!/usr/bin/env bash
# Compose Watch: recarga durante el desarrollo: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Verlo funcionar ===

docker compose watch > watch.log 2>&1 &

echo '<h1>Ofertas</h1>' > web/index.html
curl -s localhost:8000

echo 'tabulate' >> requirements.txt

docker compose exec web pip list

# === Qué pasa sin --chown ===

grep COPY Dockerfile
docker compose watch > watch.log 2>&1 &

rm web/index.html

grep -i denied watch.log
kill %1
