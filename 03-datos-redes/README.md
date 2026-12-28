# Módulo 3. Datos y redes

Lecciones del módulo, cada una con sus ficheros y sus órdenes:

| Lección | Carpeta |
|---|---|
| Volúmenes: datos que sobreviven al contenedor | [`01-volume`](01-volume/) |
| Bind mounts y tmpfs: tu carpeta y la memoria | [`02-bind-mounts-tmpfs`](02-bind-mounts-tmpfs/) |
| Copiar y restaurar volúmenes | [`03-backup-volumenes`](03-backup-volumenes/) |
| Redes de Docker: bridge, host y none | [`04-network`](04-network/) |
| Redes propias y DNS entre contenedores | [`05-dns-redes-definidas`](05-dns-redes-definidas/) |

Antes de ejecutar nada, desde la carpeta del
repositorio:

```bash
uv sync
uv run python datos/descargar.py
```

La descarga trae el laboratorio completo de Brújula (`datos/brujula-docker/`),
con su `compose.yaml`, los datos CSV y el esquema SQL.
