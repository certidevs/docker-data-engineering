#!/usr/bin/env bash
# Consumo de recursos con docker stats: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Una muestra ===

docker run -d --name carga --cpus 0.5 alpine:3 sh -c 'while true; do :; done'
docker run -d --name web nginx:stable-alpine
docker stats --no-stream

# === Leer la CPU ===

for i in 1 2 3; do docker stats --no-stream --format '{{.Name}} {{.CPUPerc}} {{.MemUsage}}' carga; sleep 1; done

# === Elegir columnas y mirar dentro ===

docker stats --no-stream --format 'table {{.Name}}\t{{.CPUPerc}}\t{{.MemUsage}}\t{{.PIDs}}'
docker top carga
docker stats --no-stream --format '{{json .}}' web

# === Leer la memoria ===

docker run -d --name memoria -m 200m python:3.14-slim python -c 'import time; x = bytearray(120*1024*1024); time.sleep(600)'
sleep 3; docker stats --no-stream --format 'table {{.Name}}\t{{.CPUPerc}}\t{{.MemUsage}}\t{{.PIDs}}'
docker exec memoria cat /sys/fs/cgroup/memory.max /sys/fs/cgroup/memory.current

# === Guardar muestras para comparar ===

for i in 1 2 3; do docker stats --no-stream --format '{{.Name}},{{.CPUPerc}},{{.MemUsage}}' carga >> muestras.csv; sleep 2; done
cat muestras.csv

# === Cuidado con lo que se ve desde dentro ===

docker run --rm -m 64m alpine:3 free -m

# === Tu turno ===

docker rm -f carga
docker run -d --name carga --cpus 0.25 alpine:3 sh -c 'while true; do :; done'
docker run -d --name libre alpine:3 sh -c 'while true; do :; done'

docker stats --no-stream --format 'table {{.Name}}\t{{.CPUPerc}}\t{{.MemUsage}}' carga libre
