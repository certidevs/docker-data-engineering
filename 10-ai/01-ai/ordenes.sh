#!/usr/bin/env bash
# Docker para IA: mapa y primera aplicación portable: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === La aplicación y su doble ===

docker compose up -d
curl -s "localhost:8000/?q=botas+impermeables"

# === Qué pide la aplicación al modelo ===

docker compose logs app
docker compose logs doble

LLM_URL=http://model-runner.docker.internal/engines/v1 LLM_MODEL=ai/smollm2:360M-Q4_K_M docker compose up -d

# === Cuando el modelo no responde ===

docker compose stop doble
curl -i "localhost:8000/?q=botas"

docker compose up -d
LLM_URL=http://doble:8000 docker compose up -d
curl -s "localhost:8000/?q=botas"

# === Docker Skills para tu agente ===

npx skills add docker/skills
