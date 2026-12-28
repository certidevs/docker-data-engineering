# Chuleta de operación y diagnóstico

Las órdenes para ver qué pasa dentro de un contenedor y limpiar cuando sobra.

## Estado y recursos

| Orden | Qué hace |
|---|---|
| `docker ps` | Contenedores en marcha |
| `docker ps -a` | También los parados |
| `docker stats` | CPU y memoria en directo |
| `docker inspect web` | La configuración completa en JSON |
| `docker logs -f web` | Sigue los logs de un contenedor |
| `docker logs --since 30m web` | Solo los últimos treinta minutos |

## Entrar y depurar

| Orden | Qué hace |
|---|---|
| `docker exec -it web sh` | Abre una shell dentro del contenedor |
| `docker exec web ps aux` | Lista sus procesos |
| `docker cp web:/var/log/app.log ./` | Copia un fichero hacia fuera |
| `docker top web` | Procesos del contenedor, como en el host |

## Limpiar

| Orden | Qué hace |
|---|---|
| `docker image prune` | Borra imágenes sin usar |
| `docker container prune` | Borra contenedores parados |
| `docker volume prune` | Borra volúmenes sin contenedor |
| `docker system prune` | Limpia todo lo que no esté en uso |
| `docker system df` | Cuánto ocupa cada tipo de objeto |
