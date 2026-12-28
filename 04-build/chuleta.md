# Chuleta de construcción de imágenes

Las órdenes que más se repiten al construir imágenes, en el orden en que las
usas.

## Construir

| Orden | Qué hace |
|---|---|
| `docker build -t tienda:1.0 .` | Construye desde el `Dockerfile` de la carpeta actual |
| `docker build --no-cache -t tienda:1.0 .` | Construye sin reutilizar la caché |
| `docker build --build-arg ENTORNO=produccion -t tienda:1.0 .` | Pasa un `ARG` al build |
| `docker buildx build --platform linux/amd64,linux/arm64 -t tienda:1.0 .` | Construye para varias plataformas |
| `docker buildx bake` | Construye lo que dice `docker-bake.hcl` |

## Dockerfile

| Instrucción | Qué hace |
|---|---|
| `FROM python:3.14-slim AS build` | Empieza una etapa con imagen base y nombre |
| `WORKDIR /app` | Carpeta de trabajo del contenedor |
| `COPY app.py .` | Copia un fichero a la imagen |
| `COPY --from=build /deps /app/deps` | Copia desde otra etapa |
| `RUN pip install --no-cache-dir flask` | Ejecuta un comando y guarda el resultado |
| `ARG ENTORNO=desarrollo` | Variable disponible solo al construir |
| `ENV ENTORNO=$ENTORNO` | Variable disponible también al ejecutar |
| `USER app` | Ejecuta como ese usuario, no como root |
| `EXPOSE 8000` | Documenta el puerto que escucha |
| `CMD ["python", "app.py"]` | Comando por defecto al arrancar |

## Inspeccionar

| Orden | Qué hace |
|---|---|
| `docker image ls` | Lista las imágenes descargadas |
| `docker image inspect tienda:1.0` | Muestra su configuración en JSON |
| `docker history tienda:1.0` | Muestra las capas que la forman |
| `docker scout cves tienda:1.0` | Lista las vulnerabilidades conocidas |
