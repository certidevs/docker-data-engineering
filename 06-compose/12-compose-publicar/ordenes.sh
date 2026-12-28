#!/usr/bin/env bash
# Publicar y ejecutar pilas Compose como artefacto OCI: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Un registro para practicar ===

docker run -d --name registro -p 127.0.0.1:5001:5000 registry:3

# === Publicar la pila del laboratorio tal cual ===

docker compose publish --insecure-registry localhost:5001/brujula:1.0
echo $?

# === Una pila que sí se puede repartir ===

docker compose -f brujula.yaml publish localhost:5001/brujula:1.0
docker compose -f brujula.yaml publish --insecure-registry localhost:5001/brujula:1.0

# === Revisar antes de ejecutar ===

mkdir ~/otra && cd ~/otra
docker compose --insecure-registry localhost:5001 \
  -f oci://localhost:5001/brujula:1.0 config \
  | grep -E -e 'image:|host_ip|published|type:|source:|PASSWORD' \
            -e 'privileged|cap_add|security_opt|network_mode|pid:|devices'

# === Arrancar desde el registro ===

docker compose --insecure-registry localhost:5001 \
  -f oci://localhost:5001/brujula:1.0 up -d --wait
curl -s localhost:8080
docker compose -p brujula ps --format 'table {{.Service}}\t{{.Status}}'
