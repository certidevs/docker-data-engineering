#!/usr/bin/env bash
# Instalar y verificar Docker: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === macOS ===

docker version

# === Linux ===

sudo apt remove $(dpkg --get-selections docker.io docker-compose docker-compose-v2 docker-doc docker-buildx podman-docker containerd runc | cut -f1)

sudo apt update
sudo apt install ca-certificates curl
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc

sudo tee /etc/apt/sources.list.d/docker.sources <<EOF
Types: deb
URIs: https://download.docker.com/linux/ubuntu
Suites: $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}")
Components: stable
Architectures: $(dpkg --print-architecture)
Signed-By: /etc/apt/keyrings/docker.asc
EOF

sudo apt update
sudo apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

# === Usar Docker sin sudo ===

sudo groupadd docker
sudo usermod -aG docker $USER

# === La prueba de que funciona ===

docker run --rm hello-world

docker compose up -d --wait
curl -s http://localhost:8088 | grep title
docker compose down

# === Cuando el motor está parado ===

docker desktop stop
docker version
docker desktop start

sudo systemctl stop docker.socket docker.service
docker version
sudo systemctl start docker
