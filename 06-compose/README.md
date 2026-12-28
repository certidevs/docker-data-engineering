# Módulo 6. Compose

Lecciones del módulo, cada una con sus ficheros y sus órdenes:

| Lección | Carpeta |
|---|---|
| Docker Compose: tu primera aplicación | [`01-compose`](01-compose/) |
| Servicios en Docker Compose | [`02-compose-services`](02-compose-services/) |
| Volúmenes y persistencia en Compose | [`03-compose-volume`](03-compose-volume/) |
| Redes en Docker Compose | [`04-compose-network`](04-compose-network/) |
| Variables de entorno en Docker Compose | [`05-compose-environment-variables`](05-compose-environment-variables/) |
| depends_on: orden de arranque en Compose | [`06-compose-depends-on`](06-compose-depends-on/) |
| Preparar servicios antes de arrancar con pre_start | [`07-compose-pre-start`](07-compose-pre-start/) |
| Construir imágenes desde Docker Compose | [`08-compose-build`](08-compose-build/) |
| Compose Watch: recarga durante el desarrollo | [`09-compose-watch`](09-compose-watch/) |
| Perfiles de Compose: servicios opcionales | [`10-compose-profiles`](10-compose-profiles/) |
| Varios ficheros Compose y entornos | [`11-compose-multiples-ficheros`](11-compose-multiples-ficheros/) |
| Publicar y ejecutar pilas Compose como artefacto OCI | [`12-compose-publicar`](12-compose-publicar/) |
| Proyecto: web, base de datos y caché con Compose | [`13-compose-pila-desarrollo`](13-compose-pila-desarrollo/) |

Antes de ejecutar nada, desde la carpeta del repositorio:

```bash
uv sync
uv run python datos/descargar.py
```

Cada `README.md` de lección dice qué ficheros trae y cómo se ejecuta; la explicación del tema está en la lección del curso.
