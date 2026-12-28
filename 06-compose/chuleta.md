# Chuleta de Docker Compose

La sintaxis de `compose.yaml` y las órdenes para trabajar con una pila.

## compose.yaml

| Clave | Qué hace |
|---|---|
| `services:` | Lista los contenedores de la pila |
| `image: nginx:1.30-alpine` | Imagen lista para usar |
| `build: .` | Construye la imagen desde el `Dockerfile` |
| `ports: ["127.0.0.1:8080:80"]` | Publica el puerto hacia tu equipo |
| `environment: ENTORNO=desarrollo` | Variables del contenedor |
| `volumes: - pgdata:/var/lib/postgresql` | Guarda datos en un volumen |
| `depends_on: - db` | Arranca después de ese servicio |
| `healthcheck:` | Prueba periódica de que el servicio responde |
| `profiles: - herramientas` | Servicio solo con `--profile` |
| `restart: unless-stopped` | Vuelve a arrancar si se cae |

## Órdenes

| Orden | Qué hace |
|---|---|
| `docker compose up -d` | Levanta la pila en segundo plano |
| `docker compose up -d --wait` | Espera a que los healthchecks pasen |
| `docker compose down` | Para y borra contenedores y red (no los volúmenes) |
| `docker compose down -v` | Además borra los volúmenes de la pila |
| `docker compose ps` | Muestra el estado de la pila |
| `docker compose logs -f web` | Sigue los logs de un servicio |
| `docker compose exec db psql -U brujula` | Abre un programa dentro del servicio |
| `docker compose config` | Muestra el fichero ya fusionado |
