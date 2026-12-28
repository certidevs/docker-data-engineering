# Módulo 9. CI/CD

Lecciones del módulo, cada una con sus ficheros y sus órdenes:

| Lección | Carpeta |
|---|---|
| Docker en GitHub Actions: construir y publicar | [`01-github-actions`](01-github-actions/) |
| Testcontainers: pruebas con una base de datos real | [`02-testcontainers`](02-testcontainers/) |
| Docker Build Cloud: construcciones remotas | [`03-build-cloud-compose-bridge-watch`](03-build-cloud-compose-bridge-watch/) |
| Docker Offload: construir y ejecutar en la nube | [`04-offload`](04-offload/) |

Antes de ejecutar nada, desde la carpeta del repositorio:

```bash
uv sync
uv run python datos/descargar.py
```

Cada `README.md` de lección dice qué ficheros trae y cómo se ejecuta; la explicación del tema está en la lección del curso.
