#!/usr/bin/env bash
# Redes en Docker Compose: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Quién ve a quién ===

docker compose up -d
docker network ls --filter label=com.docker.compose.project=redes
docker compose exec proxy getent hosts api
docker compose exec api getent hosts db
docker compose exec proxy ping -c 1 db

# === Alias, red interna y puerto publicado ===

docker compose exec api getent hosts backend
docker compose port proxy 80
docker compose exec db wget -T 3 -qO- https://example.com

# === Compartir una red entre proyectos ===

docker network create compartida

# === Buscar dónde falla una conexión ===

docker compose exec api nc -zv db 6379
docker network inspect redes_privada --format '{{range .Containers}}{{.Name}}  {{.IPv4Address}}{{"\n"}}{{end}}' | sort
