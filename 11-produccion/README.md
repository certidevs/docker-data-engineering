# Módulo 11. Producción

Lecciones del módulo, cada una con sus ficheros y sus órdenes:

| Lección | Carpeta |
|---|---|
| Desplegar con Docker Compose en un servidor | [`01-compose-servidor`](01-compose-servidor/) |
| Servir con HTTPS detrás de un proxy inverso | [`02-https-proxy-inverso`](02-https-proxy-inverso/) |
| Desplegar automáticamente desde CI/CD | [`03-despliegue-continuo`](03-despliegue-continuo/) |
| De Compose a Kubernetes: Compose Bridge | [`04-kubernetes`](04-kubernetes/) |

Antes de ejecutar nada, desde la carpeta del repositorio:

```bash
uv sync
uv run python datos/descargar.py
```

Cada `README.md` de lección dice qué ficheros trae y cómo se ejecuta; la explicación del tema está en la lección del curso.
