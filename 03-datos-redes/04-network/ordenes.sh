#!/usr/bin/env bash
# Redes de Docker: bridge, host y none: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Las redes que ya tienes ===

docker network ls
docker run -d --name web nginx:stable-alpine
docker inspect web --format '{{.NetworkSettings.Networks.bridge.IPAddress}}'
docker network inspect bridge --format '{{(index .IPAM.Config 0).Subnet}}'

# === La red por defecto no resuelve nombres ===

docker run -d --name servidor nginx:stable-alpine
docker run --rm alpine:3 wget -qO- -T 3 http://servidor
IP=$(docker inspect servidor --format '{{.NetworkSettings.Networks.bridge.IPAddress}}')
docker run --rm alpine:3 wget -qO- -T 3 http://$IP | grep '<h1>'

# === Sin red y con la red del host ===

docker run --rm --network none alpine:3 ip -4 addr
docker run --rm --network none alpine:3 ping -c1 -W2 1.1.1.1
docker run -d --name enhost --network host -p 9999:80 nginx:stable-alpine
curl -s --retry 5 --retry-connrefused http://localhost:80 | grep '<h1>'

# === Varias redes en un contenedor ===

docker network create frontal
docker network create trasera
docker run -d --name api --network frontal nginx:stable-alpine
docker network connect trasera api
docker inspect api --format '{{range $red, $c := .NetworkSettings.Networks}}{{$red}} {{$c.IPAddress}}{{println}}{{end}}'
docker network disconnect frontal api
docker network rm trasera

docker network create --internal interna
docker run --rm --network interna alpine:3 ping -c1 -W2 1.1.1.1

# === Puertos y localhost entre contenedores ===

docker run --rm --add-host=host.docker.internal:host-gateway alpine:3 getent hosts host.docker.internal

docker rm -f web servidor enhost api
docker network rm frontal trasera interna

# === Tu turno ===

docker run -d --name oferta -p 127.0.0.1:8085:80 nginx:stable-alpine
IP=$(docker inspect oferta --format '{{.NetworkSettings.Networks.bridge.IPAddress}}')

docker run --rm alpine:3 wget -qO- -T 3 http://$IP
docker run --rm alpine:3 wget -qO- -T 3 http://$IP:8085
docker run --rm --network none alpine:3 wget -qO- -T 3 http://$IP
docker rm -f oferta
