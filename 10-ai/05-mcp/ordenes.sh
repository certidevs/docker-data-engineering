#!/usr/bin/env bash
# Servidores MCP con Docker: catálogo y gateway: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Preparar el entorno ===

docker mcp catalog pull mcp/docker-mcp-catalog
docker mcp catalog server ls mcp/docker-mcp-catalog

# === Crear un perfil ===

docker mcp profile create --name web-dev
docker mcp profile server add web_dev --server catalog://mcp/docker-mcp-catalog/time
docker mcp profile server ls --filter profile=web_dev

# === Probar las herramientas sin asistente ===

(cat mensajes.jsonl; sleep 60) | docker mcp gateway run --profile web_dev > respuestas.jsonl 2> gateway.log
grep '"id":2' respuestas.jsonl | grep -o '"name":"[a-z_]*"'
grep '"id":3' respuestas.jsonl

docker mcp feature disable dynamic-tools

# === Qué hace el gateway ===

grep -E "Running|verified" gateway.log

# === Cuando pides algo que no existe ===

(cat mensajes.jsonl; sleep 60) | docker mcp gateway run --profile web_dev > respuestas.jsonl 2> gateway.log
grep '"id":4' respuestas.jsonl
docker mcp profile server ls --filter profile=web-dev
docker mcp gateway run --profile web-dev

# === Conectar un cliente ===

docker mcp client connect vscode --profile web_dev

# === Compartir la configuración ===

mkdir -p .docker
docker mcp profile export web_dev .docker/mcp-profile.json
docker mcp profile import .docker/mcp-profile.json

# === Un catálogo para el equipo ===

docker mcp catalog create registry.example.com/mcp/equipo:latest \
  --title "Herramientas del equipo" \
  --server catalog://mcp/docker-mcp-catalog/time
docker mcp catalog server ls registry.example.com/mcp/equipo:latest
