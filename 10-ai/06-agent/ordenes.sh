#!/usr/bin/env bash
# Docker Agent: equipos de agentes en un YAML: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === La clave del modelo ===

export OPENAI_API_KEY=tu_clave

# === Comprobar el fichero antes de ejecutarlo ===

docker agent run revisor.yaml --dry-run
sed -i.bak 's/sub_agents:/sub_agent:/' revisor.yaml
docker agent run revisor.yaml --dry-run
mv revisor.yaml.bak revisor.yaml

# === Ejecutarlo ===

docker agent run revisor.yaml

# === Compartir el agente ===

docker run -d --name registro -p 127.0.0.1:5000:5000 registry:3
docker agent share push ./revisor.yaml localhost:5000/revisor
docker agent share pull localhost:5000/revisor
