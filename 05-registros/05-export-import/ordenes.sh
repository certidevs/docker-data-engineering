#!/usr/bin/env bash
# Exportar y transferir imágenes: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === save y load ===

docker tag saludo:1.0 saludo:copia
docker save -o imagen.tar saludo:copia
docker rmi saludo:copia
docker load -i imagen.tar
docker image inspect saludo:copia --format 'Cmd={{.Config.Cmd}} Capas={{len .RootFS.Layers}}'

shasum -a 256 imagen.tar

# === Un paquete sin conexión para Compose ===

docker compose pull
docker compose config --images
docker save -o aplicacion.tar $(docker compose config --images)

docker load -i aplicacion.tar
docker compose up -d --pull never

# === export e import ===

docker run -d --name notas -v datos-notas:/datos alpine:3.23 sleep 1d
docker exec notas sh -c "echo configuracion > /etc/notas.conf; echo nota > /datos/nota.txt"
docker export -o contenedor.tar notas
tar -tf contenedor.tar | grep -E '^(etc/notas.conf|datos/)'

docker import contenedor.tar notas:importada
docker image inspect notas:importada --format 'Cmd={{.Config.Cmd}} Env={{.Config.Env}} Capas={{len .RootFS.Layers}}'
docker run --rm notas:importada
docker run --rm notas:importada cat /etc/notas.conf

# === Los datos se copian aparte ===

docker run --rm -v datos-notas:/datos:ro -v "$PWD":/copia alpine:3.23 \
  tar -czf /copia/datos.tar.gz -C /datos .

docker volume create datos-restaurados
docker run --rm -v datos-restaurados:/datos -v "$PWD":/copia:ro alpine:3.23 \
  tar -xzf /copia/datos.tar.gz -C /datos
docker run --rm -v datos-restaurados:/datos alpine:3.23 cat /datos/nota.txt
