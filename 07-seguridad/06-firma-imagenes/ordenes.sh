#!/usr/bin/env bash
# Firmar y verificar imágenes con Cosign: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Instala Cosign ===

curl -O -L https://github.com/sigstore/cosign/releases/latest/download/cosign-linux-amd64
sudo mv cosign-linux-amd64 /usr/local/bin/cosign
sudo chmod +x /usr/local/bin/cosign

# === Publica la web en tu registro ===

docker run -d --name registro -p 127.0.0.1:5001:5000 registry:3
docker build -f Dockerfile.web -t localhost:5001/brujula-web:1.0 .
docker push localhost:5001/brujula-web:1.0

# === Las claves y la firma ===

cosign generate-key-pair

cosign signing-config create --out sin-registro-publico.json
DIGEST=$(docker buildx imagetools inspect localhost:5001/brujula-web:1.0 \
  --format '{{.Manifest.Digest}}')
IMAGEN=localhost:5001/brujula-web@$DIGEST
echo $IMAGEN
cosign sign --key cosign.key --signing-config sin-registro-publico.json "$IMAGEN"
cosign tree "$IMAGEN"

# === Verifica antes de usar ===

cosign verify --key cosign.pub --rekor-threshold=0 "$IMAGEN"

docker run -d --name web-firmada -p 127.0.0.1:8080:80 "$IMAGEN"
sleep 2
curl -s localhost:8080 | grep '<h1>'
docker rm -f web-firmada

# === Alguien cambia la etiqueta ===

sed -i.bak 's/<h1>Brújula/<h1>Brújula falsa/' web/index.html
docker build -q -f Dockerfile.web -t localhost:5001/brujula-web:1.0 .
docker push -q localhost:5001/brujula-web:1.0
docker buildx imagetools inspect localhost:5001/brujula-web:1.0 \
  --format '{{println .Manifest.Digest}}'
cosign verify --key cosign.pub --rekor-threshold=0 localhost:5001/brujula-web:1.0
cosign verify --key cosign.pub --rekor-threshold=0 "$IMAGEN" > /dev/null 2>&1 \
  && echo correcto

# === Cuándo sí publicar la firma ===

cosign sign --key cosign.key --tlog-upload=false "$IMAGEN"

# === Tu turno ===

docker build -q -f Dockerfile.web -t localhost:5001/brujula-web:1.0 .
docker push -q localhost:5001/brujula-web:1.0
cosign verify --key cosign.pub --rekor-threshold=0 localhost:5001/brujula-web:1.0

DIGEST=$(docker buildx imagetools inspect localhost:5001/brujula-web:1.0 \
  --format '{{.Manifest.Digest}}')
cosign sign --key cosign.key --signing-config sin-registro-publico.json \
  "localhost:5001/brujula-web@$DIGEST"
cosign verify --key cosign.pub --rekor-threshold=0 localhost:5001/brujula-web:1.0
docker rm -f -v registro
