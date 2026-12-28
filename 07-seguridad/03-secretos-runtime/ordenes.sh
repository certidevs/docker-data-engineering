#!/usr/bin/env bash
# Secretos en ejecución sin variables ni capas: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Por qué una variable de entorno no basta ===

docker run -d --name db-mal -e POSTGRES_PASSWORD=clave-de-ejemplo postgres:18
docker inspect db-mal -f '{{range .Config.Env}}{{println .}}{{end}}'
docker exec db-mal sh -c 'echo $POSTGRES_PASSWORD'

# === Secretos de Compose ===

printf '%s' 'clave-de-ejemplo' > db_password.txt
echo 'db_password.txt' >> .gitignore
echo 'db_password.txt' >> .dockerignore

# === Leerlo desde tu código ===

docker compose up -d
sleep 3
docker compose logs informe
docker compose exec db ls -l /run/secrets
docker inspect secretos-run-db-1 \
  -f '{{range .Config.Env}}{{println .}}{{end}}' | grep PASSWORD

# === Secretos desde una variable del anfitrión ===

docker compose down
API_TOKEN=tk_ejemplo_123 docker compose -f compose.entorno.yaml run --rm informe
docker compose -f compose.entorno.yaml run --rm informe
docker run --rm -e POSTGRES_PASSWORD=a \
  -e POSTGRES_PASSWORD_FILE=/run/secrets/db_password postgres:18

# === Sin Compose ===

docker run -d --name db -e POSTGRES_PASSWORD_FILE=/run/secrets/db_password \
  --mount type=bind,src="$PWD/db_password.txt",dst=/run/secrets/db_password,readonly \
  postgres:18
sleep 5
docker ps -a --filter "name=^db$" --format '{{.Status}}'
docker rm -f -v db

# === Comprueba que no se ha colado en la imagen ===

docker compose build informe
docker history --no-trunc secretos-run-informe | grep -c clave-de-ejemplo
docker run --rm secretos-run-informe ls /app /run/secrets

# === Tu turno ===

docker compose up -d
printf '%s' 'clave-nueva' > db_password.txt
docker compose up -d --force-recreate
sleep 3
docker compose logs informe

docker compose exec db psql -U postgres -c "ALTER USER postgres PASSWORD 'clave-nueva';"
docker compose up -d
sleep 3
docker compose logs informe
docker compose down -v
