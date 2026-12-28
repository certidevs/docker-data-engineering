# Chuleta de introducción

Las órdenes de primer contacto con Docker, antes de construir nada.

## Ver el motor

| Orden | Qué hace |
|---|---|
| `docker version` | Versión del cliente y del motor |
| `docker info` | Estado del motor y de sus recursos |
| `docker ps` | Contenedores en marcha |
| `docker image ls` | Imágenes descargadas |

## Ejecutar una imagen

| Orden | Qué hace |
|---|---|
| `docker run --rm nginx:stable-alpine` | Ejecuta y borra el contenedor al acabar |
| `docker run -d --name web -p 127.0.0.1:8080:80 nginx:stable-alpine` | En segundo plano, con nombre y puerto |
| `docker run -it --rm alpine:3 sh` | Abre una shell dentro del contenedor |
| `docker stop web` | Para el contenedor |
| `docker rm web` | Borra el contenedor parado |
