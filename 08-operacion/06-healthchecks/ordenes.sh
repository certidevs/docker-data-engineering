#!/usr/bin/env bash
# Healthchecks: saber si un servicio responde: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Declararlo en la imagen ===

docker build -q -t web-vigilada .
docker run -d --name web web-vigilada
docker ps --format 'table {{.Names}}\t{{.Status}}'
sleep 7; docker ps --format 'table {{.Names}}\t{{.Status}}'

# === Cuando falla ===

docker exec web mv /usr/share/nginx/html/index.html /tmp/
sleep 18; docker ps --format 'table {{.Names}}\t{{.Status}}'
docker inspect web --format '{{.State.Health.Status}}, fallos seguidos: {{.State.Health.FailingStreak}}'
docker inspect web --format '{{range .State.Health.Log}}{{.Output}}{{end}}' | tail -n 2
docker exec web mv /tmp/index.html /usr/share/nginx/html/
sleep 7; docker inspect web --format '{{.State.Health.Status}}'

# === Declararlo al ejecutar ===

docker run -d --name db -e POSTGRES_PASSWORD=solo-de-ejemplo --health-cmd 'pg_isready -h 127.0.0.1 -U postgres' --health-interval 2s postgres:18
docker inspect db --format '{{.State.Health.Status}}'
until [ "$(docker inspect db --format '{{.State.Health.Status}}')" = healthy ]; do sleep 1; done; echo lista
docker exec db psql -U postgres -tc 'select 42'

# === El margen de arranque ===

docker run -d --name tarda --health-cmd 'test -f /tmp/listo' --health-interval 2s --health-retries 2 --health-start-period 10s --health-timeout 3s alpine:3 sleep 100
sleep 6; docker inspect tarda --format '{{.State.Health.Status}} {{.State.Health.FailingStreak}}'
sleep 10; docker inspect tarda --format '{{.State.Health.Status}} {{.State.Health.FailingStreak}}'

# === Tu turno ===

docker rm -f web
docker build -q -t web-vigilada .
docker run -d --name web web-vigilada

sleep 20; docker inspect web --format '{{.State.Health.Status}}'
docker inspect web --format '{{range .State.Health.Log}}{{.Output}}{{end}}' | tail -n 2
docker exec web sh -c 'echo ok > /usr/share/nginx/html/salud'
sleep 7; docker inspect web --format '{{.State.Health.Status}}'
