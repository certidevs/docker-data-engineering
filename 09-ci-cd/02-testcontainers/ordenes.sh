#!/usr/bin/env bash
# Testcontainers: pruebas con una base de datos real: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Preparar el proyecto ===

python3 -m venv .venv
. .venv/bin/activate
pip install -r requirements.txt

# === Las pruebas ===

pytest -v

# === Qué ocurre por debajo ===

python mirar.py
sleep 15
docker ps -a --format "table {{.Image}}\t{{.Status}}"

# === Errores típicos ===

DOCKER_HOST=tcp://localhost:9999 pytest -q
