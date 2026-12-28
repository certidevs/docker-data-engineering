#!/usr/bin/env bash
# Configurar el motor con daemon.json: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Validar antes de reiniciar ===

dockerd --validate --config-file=daemon.json
echo '{"default-stop-time": 30}' > errata.json
dockerd --validate --config-file=errata.json
echo '{"log-opts": {"max-size": 10}}' > numero.json
dockerd --validate --config-file=numero.json

docker run --rm -v "$PWD/daemon.json:/daemon.json:ro" --entrypoint dockerd docker:29-dind \
  --validate --config-file=/daemon.json

# === Aplicar el cambio y comprobarlo ===

docker run -d --name viejo alpine:3 sleep 600
sudo cp daemon.json /etc/docker/daemon.json
sudo systemctl restart docker
docker info --format '{{.LoggingDriver}} {{.LiveRestoreEnabled}} {{.DefaultAddressPools}}'

# === Lo que no cambia en los contenedores viejos ===

docker start viejo
docker run -d --name nuevo alpine:3 sleep 600
docker inspect viejo nuevo \
  --format '{{.Name}} {{.HostConfig.LogConfig.Type}} {{.HostConfig.LogConfig.Config}}'
time docker stop viejo

# === Redes, live-restore y registros ===

docker network create a
docker network create b
docker network inspect a b --format '{{.Name}} {{range .IPAM.Config}}{{.Subnet}}{{end}}'

# === Tu turno ===

docker run -d --name rapido alpine:3 sleep 600
docker run -d --name lento --stop-timeout 20 alpine:3 sleep 600

time docker stop rapido
time docker stop lento
