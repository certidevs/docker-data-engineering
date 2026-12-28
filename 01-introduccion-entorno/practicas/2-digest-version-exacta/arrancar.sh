#!/usr/bin/env bash
set -euo pipefail
docker run -d --rm --name practica-01-digest \
  python:3.14-slim sleep 300
