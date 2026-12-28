# Módulo 7. Seguridad

Lecciones del módulo, cada una con sus ficheros y sus órdenes:

| Lección | Carpeta |
|---|---|
| Contenedores sin root y modo rootless | [`01-usuario-no-root`](01-usuario-no-root/) |
| Capabilities, solo lectura y seccomp | [`02-capabilities-readonly`](02-capabilities-readonly/) |
| Secretos en ejecución sin variables ni capas | [`03-secretos-runtime`](03-secretos-runtime/) |
| Analizar imágenes con Docker Scout | [`04-scout`](04-scout/) |
| Migrar a Docker Hardened Images | [`05-hardened-images`](05-hardened-images/) |
| Firmar y verificar imágenes con Cosign | [`06-firma-imagenes`](06-firma-imagenes/) |

Antes de ejecutar nada, desde la carpeta del repositorio:

```bash
uv sync
uv run python datos/descargar.py
```

Cada `README.md` de lección dice qué ficheros trae y cómo se ejecuta; la explicación del tema está en la lección del curso.
