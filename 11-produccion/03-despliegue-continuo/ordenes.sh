#!/usr/bin/env bash
# Desplegar automáticamente desde CI/CD: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Revisar el YAML antes de subirlo ===

docker run --rm -v "$PWD:/repo" -w /repo rhysd/actionlint:1.7.12 .github/workflows/desplegar.yml

# === Ensayarlo sin servidor ===

docker run -d --name registro -p 127.0.0.1:5001:5000 registry:3
docker context create servidor --docker "host=$(docker context inspect -f '{{.Endpoints.docker.Host}}')"
export IMAGEN=localhost:5001/brujula-web:v1.0.0 PUERTO=8080
docker build -q -t $IMAGEN .
docker push -q $IMAGEN
docker image rm $IMAGEN
docker --context servidor compose pull
docker --context servidor compose up -d --wait
curl -s http://localhost:8080 | grep Versión

export IMAGEN=localhost:5001/brujula-web:v1.1.0
docker build -q -t $IMAGEN .
docker push -q $IMAGEN
docker --context servidor compose pull
docker --context servidor compose up -d --wait
curl -s http://localhost:8080 | grep Versión

# === Cuando la comprobación falla ===

export IMAGEN=localhost:5001/brujula-web:v1.2.0
docker build -q -t $IMAGEN .
docker push -q $IMAGEN
docker --context servidor compose pull
docker --context servidor compose up -d --wait
curl -s http://localhost:8080 | grep h1

# === Volver atrás ===

IMAGEN=localhost:5001/brujula-web:v1.1.0 docker --context servidor compose up -d --wait
curl -s http://localhost:8080 | grep Versión

export IMAGEN=$(docker image inspect --format '{{index .RepoDigests 0}}' localhost:5001/brujula-web:v1.0.0)
echo $IMAGEN
docker --context servidor compose up -d --wait
curl -s http://localhost:8080 | grep Versión

# === Tu turno ===

ANTES=$(docker image inspect --format '{{index .RepoDigests 0}}' localhost:5001/brujula-web:v1.0.0)
docker tag localhost:5001/brujula-web:v1.1.0 localhost:5001/brujula-web:v1.0.0
docker push -q localhost:5001/brujula-web:v1.0.0
