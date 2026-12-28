# Módulo 8. Operación

Lecciones del módulo, cada una con sus ficheros y sus órdenes:

| Lección | Carpeta |
|---|---|
| Logs: leer lo que dice un contenedor | [`01-logs`](01-logs/) |
| Configurar el motor con daemon.json | [`02-configurar-motor`](02-configurar-motor/) |
| Usar Docker detrás de un proxy y con certificados propios | [`03-proxy-certificados`](03-proxy-certificados/) |
| Consumo de recursos con docker stats | [`04-stats`](04-stats/) |
| Límites de memoria, CPU y procesos | [`05-constraints`](05-constraints/) |
| Healthchecks: saber si un servicio responde | [`06-healthchecks`](06-healthchecks/) |
| Espacio en disco y limpieza segura | [`07-espacio-limpieza`](07-espacio-limpieza/) |
| Diagnosticar contenedores que fallan | [`08-troubleshooting`](08-troubleshooting/) |

Antes de ejecutar nada, desde la carpeta del repositorio:

```bash
uv sync
uv run python datos/descargar.py
```

Cada `README.md` de lección dice qué ficheros trae y cómo se ejecuta; la explicación del tema está en la lección del curso.
