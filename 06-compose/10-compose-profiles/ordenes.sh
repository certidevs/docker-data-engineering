#!/usr/bin/env bash
# Perfiles de Compose: servicios opcionales: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Activar un perfil ===

docker compose config --profiles
docker compose up -d
docker compose ps
docker compose --profile herramientas up -d
docker compose ps

docker compose --profile herramientas --profile tareas config --services
COMPOSE_PROFILES=herramientas,tareas docker compose config --services

# === Tareas puntuales con run ===

docker compose run --rm datos-prueba
docker compose exec db psql -U postgres -c 'SELECT * FROM clientes'

# === Detener un proyecto con perfiles ===

docker compose down
docker compose ps -a
docker compose --profile '*' down

# === Organizar los perfiles ===

docker compose --profile herramientas config
