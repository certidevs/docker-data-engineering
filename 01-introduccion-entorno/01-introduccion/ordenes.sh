#!/usr/bin/env bash
# Introducción a Docker: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Imagen y contenedor ===

docker run --rm node:24-slim node --version
docker run --rm python:3.14-slim python --version
docker run --rm postgres:18 psql --version

# === Tu primer servicio, paso a paso ===

docker run -d --name web -p 127.0.0.1:8080:80 nginx:stable-alpine

curl -sI http://localhost:8080
docker ps

docker run -d --name web2 -p 127.0.0.1:8081:80 nginx:stable-alpine
docker ps
docker rm -f web web2
