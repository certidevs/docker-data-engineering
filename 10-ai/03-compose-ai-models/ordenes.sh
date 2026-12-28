#!/usr/bin/env bash
# Modelos de IA en Docker Compose: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Arrancar con Model Runner ===

docker compose up -d
docker compose exec app printenv LLM_URL LLM_MODEL
curl -s "localhost:8000/?q=que+es+un+volumen"

# === Compartir un modelo y cambiarlo sin editar ===

MODELO_IA=ai/llama3.2 docker compose config --models
