#!/usr/bin/env bash
# Servir con HTTPS detrás de un proxy inverso: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === La tienda, en claro ===

docker compose up -d --wait
curl -I http://localhost:8080

# === Solo el proxy publica puertos ===

export COMPOSE_FILE=compose.yaml:compose.https.yaml
docker compose up -d --wait
docker compose ps --format 'table {{.Service}}\t{{.Ports}}'

# === La redirección y el certificado ===

curl -I http://localhost
curl -sS https://localhost
curl -sk https://localhost | grep h1

# === Confiar en la autoridad local ===

docker compose cp proxy:/data/caddy/pki/authorities/local/root.crt root.crt
curl -sS --cacert root.crt https://localhost | grep h1

# === Cuidado con /data ===

docker compose up -d --wait
curl -sS --cacert root.crt https://localhost
