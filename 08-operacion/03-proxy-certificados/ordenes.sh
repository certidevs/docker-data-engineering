#!/usr/bin/env bash
# Usar Docker detrás de un proxy y con certificados propios: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === El motor: proxy y certificado ===

export HTTP_PROXY=http://proxy.brujula.test:3128
export HTTPS_PROXY=http://proxy.brujula.test:3128
export NO_PROXY=localhost,127.0.0.1,.brujula.test

docker info --format '{{.HTTPProxy}} {{.NoProxy}}'
printf 'FROM alpine:3.22\nRUN apk add --no-cache curl\n' > Dockerfile
docker build -t paginas .
echo | openssl s_client -proxy proxy.brujula.test:3128 -connect registry-1.docker.io:443 \
  2>/dev/null | openssl x509 -noout -issuer

sudo cp proxy-brujula.crt /usr/local/share/ca-certificates/
sudo update-ca-certificates
sudo systemctl restart docker

# === Contenedores y construcciones ===

docker run --rm alpine:3 env | grep -i proxy | sort

# === El certificado dentro de la imagen ===

docker build -t paginas .

docker build -t paginas .
docker run --rm paginas curl -s -o /dev/null -w '%{http_code}\n' https://www.alpinelinux.org
docker image inspect paginas --format '{{.Config.Env}}'

# === Un proxy de prueba en tu equipo ===

docker run -d --name oficina mitmproxy/mitmproxy:12.3.2 mitmdump
sleep 5
docker cp oficina:/home/mitmproxy/.mitmproxy/mitmproxy-ca-cert.pem proxy-brujula.crt
docker inspect oficina --format '{{.NetworkSettings.Networks.bridge.IPAddress}}'

docker build --no-cache --build-arg https_proxy=http://172.17.0.2:8080 -t paginas .
docker run --rm -e https_proxy=http://172.17.0.2:8080 paginas curl -s -o /dev/null -w '%{http_code}\n' https://www.alpinelinux.org
