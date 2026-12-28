# Módulo 2. Contenedores

Lecciones del módulo, cada una con sus ficheros y sus órdenes:

| Lección | Carpeta |
|---|---|
| Imágenes, etiquetas y digests | [`01-images`](01-images/) |
| Ejecutar y gestionar contenedores | [`02-containers`](02-containers/) |
| Ciclo de vida y políticas de reinicio | [`03-ciclo-vida-reinicio`](03-ciclo-vida-reinicio/) |
| Entrar en un contenedor: exec, cp, attach y debug | [`04-exec-cp-depurar`](04-exec-cp-depurar/) |
| Variables de entorno, etiquetas e inspect | [`05-configuracion-entorno`](05-configuracion-entorno/) |
| Publicar puertos con seguridad | [`06-puertos`](06-puertos/) |

Antes de ejecutar nada, desde la carpeta del repositorio:

```bash
uv sync
uv run python datos/descargar.py
```

Cada `README.md` de lección dice qué ficheros trae y cómo se ejecuta; la explicación del tema está en la lección del curso.
