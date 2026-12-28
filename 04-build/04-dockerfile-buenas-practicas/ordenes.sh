#!/usr/bin/env bash
# Dockerfile rápido y ligero: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Dos Dockerfiles para la misma API ===

docker build -f Dockerfile.mal -t practicas:mal .
docker build -t practicas:bien .
docker run -d --name practicas -p 127.0.0.1:8000:8000 practicas:bien
curl localhost:8000/productos
docker rm -f practicas

# === El orden de las capas ===

echo "# un cambio" >> app.py
time docker build -q -f Dockerfile.mal -t practicas:mal .
time docker build -q -t practicas:bien .

echo "# otro cambio" >> app.py
docker build --progress=plain -t practicas:bien . 2>&1 | grep -A1 '\[[2-5]/5\]'

# === Cuánto pesa la imagen ===

docker image ls practicas

# === Borrar en la misma capa ===

docker build -f Dockerfile.separado -t limpieza:separado .
docker build -f Dockerfile.junto -t limpieza:junto .
docker image ls limpieza
docker history --format "table {{.CreatedBy}}\t{{.Size}}" limpieza:separado

# === Versiones fijadas ===

docker pull python:3.14-slim

# === La comprobación de Docker ===

docker build --check -f Dockerfile.mal . 2>&1 | sed -n '/^Check/,$p'
docker build --check . 2>&1 | tail -1

# === Tu turno ===

docker build -f Dockerfile.mal -t practicas:mal .
echo "# un cambio" >> app.py
docker build --progress=plain -f Dockerfile.mal -t practicas:mal .
docker image ls practicas
docker build --check -f Dockerfile.mal .
