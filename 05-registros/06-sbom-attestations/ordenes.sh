#!/usr/bin/env bash
# SBOM y attestations de tus imágenes: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === El proyecto de ejemplo ===

docker run -d --name registro -p 127.0.0.1:5001:5000 registry:3

# === Construir con attestations ===

docker buildx build --sbom=true --provenance=mode=max \
  --build-arg BUILD_TOKEN=tk_ejemplo_123 \
  -t localhost:5001/tareas:1.0 --push . 2>&1 |
  grep -E "sbom|attestation|pushing manifest"

# === Consultar el inventario ===

docker buildx imagetools inspect localhost:5001/tareas:1.0 \
  --format '{{range .SBOM.SPDX.packages}}{{.name}}@{{.versionInfo}}{{println}}{{end}}' \
  | grep -iE '^(flask|gunicorn|openssl|werkzeug)@'

# === Consultar la procedencia ===

docker buildx imagetools inspect localhost:5001/tareas:1.0 \
  --format '{{ json .Provenance.SLSA }}' \
  | jq '.buildDefinition.externalParameters.request.args, .runDetails.builder'

# === Una imagen sin documentos ===

docker buildx build -q --sbom=false --provenance=false \
  -t localhost:5001/tareas:sin --push .
docker buildx imagetools inspect localhost:5001/tareas:sin \
  --format '{{ json .SBOM }} {{ json .Provenance }}{{ println }}'
docker buildx imagetools inspect localhost:5001/tareas:sin

# === Revisar antes de publicar ===

docker buildx build -q --sbom=true --output type=local,dest=out .
ls out/*.json
jq '.predicate.packages | length' out/sbom.spdx.json
