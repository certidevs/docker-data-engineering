# Módulo 4. Build

Lecciones del módulo, cada una con sus ficheros y sus órdenes:

| Lección | Carpeta |
|---|---|
| Docker Build | [`01-build`](01-build/) |
| Crear imágenes con Dockerfile | [`02-dockerfile`](02-dockerfile/) |
| Build Context | [`03-build-context`](03-build-context/) |
| Dockerfile rápido y ligero | [`04-dockerfile-buenas-practicas`](04-dockerfile-buenas-practicas/) |
| ARG, ENV y secretos de build | [`05-build-args`](05-build-args/) |
| Builds multietapa | [`06-multi-stage-build`](06-multi-stage-build/) |
| Elegir la imagen base | [`07-imagenes-base`](07-imagenes-base/) |
| BuildKit: caché, secretos y SSH | [`08-buildkit-cache-secrets`](08-buildkit-cache-secrets/) |
| Imágenes multiplataforma con buildx | [`09-buildx-multiplataforma`](09-buildx-multiplataforma/) |
| Orquestar builds con Docker Bake | [`10-bake`](10-bake/) |
| Inicializar un proyecto con docker init | [`11-init`](11-init/) |

Antes de ejecutar nada, desde la carpeta del repositorio:

```bash
uv sync
uv run python datos/descargar.py
```

Cada `README.md` de lección dice qué ficheros trae y cómo se ejecuta; la explicación del tema está en la lección del curso.
