#!/usr/bin/env bash
# Build Context: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Qué es el contexto ===

docker build https://github.com/usuario/repositorio.git

# === Medir lo que envías ===

mkdir -p miapp/logs miapp/node_modules comun
cd miapp
echo 'print("Hola desde miapp")' > main.py
echo 'DB_PASSWORD=clave-de-ejemplo' > .env
echo 'arranque correcto' > logs/app.log
git init -q
dd if=/dev/urandom of=node_modules/libreria.bin bs=1048576 count=48
echo '{"moneda":"EUR"}' > ../comun/config.json

docker build --progress=plain -t contexto:todo .

# === El fichero .dockerignore ===

docker builder prune -af
docker build --progress=plain -t contexto:limpio .

# === Ficheros fuera del contexto ===

docker build -f Dockerfile.fuera .
docker build -f Dockerfile.comun --build-context comun=../comun --progress=plain --no-cache .

# === Tu turno ===

docker build --progress=plain --no-cache -t contexto:limpio .
