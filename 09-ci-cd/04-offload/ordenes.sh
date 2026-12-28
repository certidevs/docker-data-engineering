#!/usr/bin/env bash
# Docker Offload: construir y ejecutar en la nube: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Antes de empezar ===

docker offload --help

# === Crear el entorno ===

docker offload create

docker context ls
docker run --rm hello-world
docker offload status

# === Local y nube a la vez ===

docker --context desktop-linux ps -a

docker --cloud build .

docker offload status
docker run --cloud --rm hello-world

# === Tamaño y pausa ===

docker offload create --help

docker offload create --cpus 8 --idle-timeout 30m

# === Detener y eliminar ===

docker offload stop

docker offload rm
