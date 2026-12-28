#!/usr/bin/env bash
# Límites de memoria, CPU y procesos: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Memoria ===

docker run --name goloso -m 64m --memory-swap 64m python:3.14-slim python -c 'x = bytearray(200*1024*1024)'
echo $?
docker inspect goloso --format 'OOMKilled={{.State.OOMKilled}} ExitCode={{.State.ExitCode}}'

# === CPU ===

docker run -d --name libre alpine:3 sh -c 'while true; do :; done'
docker run -d --name limitado --cpus 0.25 alpine:3 sh -c 'while true; do :; done'
sleep 3; docker stats --no-stream --format 'table {{.Name}}\t{{.CPUPerc}}\t{{.MemUsage}}\t{{.PIDs}}'
docker exec limitado cat /sys/fs/cgroup/cpu.max

# === Procesos ===

docker run --rm --pids-limit 5 alpine:3 sh -c 'for i in 1 2 3 4 5 6 7 8; do sleep 2 & done; wait'
docker run -d --name web nginx:stable-alpine
docker update --memory 256m --memory-swap 256m --cpus 1 web
docker inspect web --format '{{.HostConfig.Memory}} {{.HostConfig.NanoCpus}}'

# === Combinar y verificar ===

docker run -d --name api --memory 128m --memory-reservation 64m --cpu-shares 512 --cpuset-cpus 0 alpine:3 sleep 100
docker inspect api --format '{{.HostConfig.CpusetCpus}} {{.HostConfig.CpuShares}} {{.HostConfig.MemoryReservation}} {{.HostConfig.MemorySwap}}'

# === Tu turno ===

docker run -d --name espera -m 100m --memory-swap 100m --cpus 0.5 alpine:3 sleep 300
docker inspect espera --format '{{.HostConfig.Memory}} {{.HostConfig.NanoCpus}}'
docker update --memory 200m espera
