# Build Context

Controla qué ficheros recibe el constructor, escribe un .dockerignore eficaz, usa contextos con nombre y evita enviar secretos y dependencias locales.

- `Dockerfile`
- `Dockerfile.comun`
- `Dockerfile.fuera`
- `main.py`
- `ordenes.sh`: las órdenes de la lección, en orden

`ordenes.sh` crea dos carpetas vecinas, `miapp` y `comun`. Copia los tres Dockerfile dentro de `miapp`: `Dockerfile.fuera` falla
porque `comun` queda fuera de su contexto, que es lo que enseña la lección.
