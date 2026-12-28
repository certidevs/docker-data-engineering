#!/usr/bin/env bash
# Docker Model Runner: modelos de IA en tu equipo: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Encenderlo ===

docker model status
curl -sS http://localhost:12434/engines/v1/models

docker desktop enable model-runner --tcp=12434
docker model status

# === Las órdenes ===

docker model --help

# === Descargar y preguntar ===

docker model pull ai/smollm2:360M-Q4_K_M
docker model list
docker model run ai/smollm2:360M-Q4_K_M "Explica en una frase que es un contenedor"

# === Llamar a la API ===

curl -s http://localhost:12434/engines/v1/chat/completions \
  -H "Content-Type: application/json" \
  -d '{"model": "ai/smollm2:360M-Q4_K_M", "temperature": 0,
       "messages": [{"role": "user", "content": "Responde solo con la capital de Francia"}]}' \
  | jq -r '.choices[0].message.content'
docker run --rm alpine:3 wget -qO- http://model-runner.docker.internal/engines/v1/models

# === Contexto y diagnóstico ===

docker model configure --context-size 2048 ai/smollm2:360M-Q4_K_M
docker model configure show
