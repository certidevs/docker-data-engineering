#!/usr/bin/env bash
# Docker Sandboxes: agentes de IA aislados con sbx: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === El problema ===

echo "CLAVE_API=clave-de-ejemplo" > .env
docker run -d --name base-de-datos alpine:3 sleep 600
docker run --rm -v /var/run/docker.sock:/var/run/docker.sock docker:cli \
  docker ps --format '{{.Names}}  {{.Image}}'
docker run --rm -v "$PWD:/proyecto" alpine:3 cat /proyecto/.env
docker rm -f base-de-datos

# === Instalar sbx ===

sbx version
sbx --help | grep -E "^  (run|ls|stop|rm|prune|exec|cp) "

# === Órdenes y variables que ya no existen ===

SBX_NO_TELEMETRY=1 sbx ls
sbx settings set telemetry.disabled true

# === El primer sandbox ===

cd ~/mi-proyecto
sbx run --name mi-sandbox claude

sbx run claude -- "explica este proyecto"

# === La red ===

sbx policy init --help | grep "^  - "

sbx policy init balanced
sbx policy log mi-sandbox
sbx policy allow network registry.npmjs.org

# === Kits: más herramientas ===

sbx run claude --kit sbx/playwright

# === Ciclo de vida ===

sbx ls
sbx stop mi-sandbox
sbx rm mi-sandbox
