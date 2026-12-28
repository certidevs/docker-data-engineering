#!/usr/bin/env bash
# Builds multietapa: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Comparar el tamaño ===

docker build -f Dockerfile.simple -t saludo-go:simple .
docker build -t saludo-go:multi .
docker image ls saludo-go

# === Arrancar y mirar dentro ===

docker run -d --name saludo -p 127.0.0.1:8080:8080 saludo-go:multi
curl localhost:8080
docker exec saludo sh
docker rm -f saludo

# === Las pruebas como etapa propia ===

docker build --progress=plain --target test --no-cache-filter test . 2>&1 |
  grep -E 'go test|TestMensaje|ok.*saludo'

# === Una prueba rota que no detiene nada ===

docker build -t saludo-go:v2 .

docker build -t saludo-go:v3 . 2>&1 | tail -16
docker image ls saludo-go

# === Tu turno ===

docker build --progress=plain -t saludo-go:v4 .
docker run -d --name saludo -p 127.0.0.1:8080:8080 saludo-go:v4
curl localhost:8080
curl localhost:8080/adios
docker rm -f saludo
