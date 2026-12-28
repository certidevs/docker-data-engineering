#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
REGISTRO="${REGISTRO:-localhost:5000}"
docker buildx build --platform linux/arm64 --push \
  -t "$REGISTRO/brujula-web:multi" .
