#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
REGISTRO="${REGISTRO:-localhost:5000}"
docker build -q -t "$REGISTRO/brujula-web:1" .
docker tag "$REGISTRO/brujula-web:1" "$REGISTRO/brujula-web:v1.0"
docker push "$REGISTRO/brujula-web:1"
docker push "$REGISTRO/brujula-web:v1.0"
