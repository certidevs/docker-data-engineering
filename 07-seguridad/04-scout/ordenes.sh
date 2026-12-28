#!/usr/bin/env bash
# Analizar imágenes con Docker Scout: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === El inventario no pide cuenta ===

docker pull alpine:3.23
docker scout sbom --format list local://alpine:3.23

# === El código no es la imagen ===

docker build -t tienda:1.0 .
docker scout sbom --format list fs://.
docker scout sbom --format list local://tienda:1.0 | grep -E 'Name|flask|werkzeug|openssl'

docker save tienda:1.0 -o tienda.tar
docker scout sbom --format spdx -o tienda.spdx.json archive://tienda.tar
ls tienda.*

# === Los fallos piden cuenta ===

docker scout cves local://tienda:1.0

docker scout quickview tienda:1.0
docker scout cves tienda:1.0
docker scout cves --only-severity critical,high tienda:1.0
docker scout cves --only-package flask tienda:1.0
docker scout recommendations tienda:1.0

# === Tus propias reglas ===

docker scout policy local://tienda:1.0 --policy-file no-root.rego --exit-code

docker image inspect tienda:1.0 --format '{{json .Config}}' > config.json
printf '{"source":{"image":{"config":{"config":%s}}}}' "$(cat config.json)" > imagen.json
docker run --rm -v "${PWD}:/reglas" -w /reglas openpolicyagent/opa:1.10.1 \
  eval --format pretty -d no-root.rego -i imagen.json data.docker.scout

# === Poner un control en el pipeline ===

docker scout cves tienda:1.0 --exit-code --only-severity critical,high
