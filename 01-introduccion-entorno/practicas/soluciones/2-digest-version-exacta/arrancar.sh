#!/usr/bin/env bash
set -euo pipefail
docker run -d --rm --name practica-01-digest \
  python@sha256:6d1ef73b35eb9aa9e2e268517bc82e2e8ec7a74dbac397b46c70b020331084d0 sleep 300
