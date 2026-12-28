#!/usr/bin/env bash
# Publicar puertos con seguridad: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === La portada, publicada en local ===

docker run -d --name web -p 127.0.0.1:8080:80 \
  -v ./web:/usr/share/nginx/html:ro nginx:1.30-alpine
curl -sI http://localhost:8080 | head -n 3
curl -s http://localhost:8080 | grep '<h1>'
docker port web

# === La sintaxis ===

docker run -d --name multi -p 127.0.0.1:8090:80 -p 127.0.0.1:8443:443 nginx:1.30-alpine
docker port multi

# === Todas las interfaces frente a local ===

docker run -d --name abierto -p 8082:80 nginx:1.30-alpine
docker ps --format 'table {{.Names}}\t{{.Ports}}'
IP=$(ip -4 -o addr show scope global | awk '{print $4}' | cut -d/ -f1 | head -n 1)
echo $IP
curl -s -o /dev/null -w '%{http_code}\n' http://$IP:8082
curl -s -m 3 -o /dev/null -w '%{http_code}\n' http://$IP:8080

# === Puertos elegidos por Docker ===

docker run -d --name azar -P nginx:1.30-alpine
docker port azar
docker run -d --name azar2 -p 127.0.0.1::80 nginx:1.30-alpine
docker port azar2 80

# === Puerto ocupado ===

docker run -d --name otro -p 127.0.0.1:8080:80 nginx:1.30-alpine
docker ps -a --format 'table {{.Names}}\t{{.Status}}\t{{.Ports}}'
docker rm otro
docker run -d --name otro -p 127.0.0.1:8083:80 nginx:1.30-alpine
docker port otro

# === localhost dentro de un contenedor ===

docker run --rm alpine:3 wget -qO- http://localhost:8080
IP_WEB=$(docker inspect web --format '{{.NetworkSettings.Networks.bridge.IPAddress}}')
echo $IP_WEB
docker run --rm alpine:3 wget -qO- http://$IP_WEB | grep '<h1>'

docker run --rm --add-host host.docker.internal=host-gateway alpine:3 ping -c 1 host.docker.internal
