# Desplegar automáticamente desde CI/CD

Publica la imagen y actualiza el servidor desde GitHub Actions con un contexto remoto, comprobación de salud, despliegues de uno en uno y vuelta atrás por etiqueta o digest.

- `.github/workflows/desplegar.yml`
- `Dockerfile`
- `compose.yaml`
- `ordenes.sh`: las órdenes de la lección, en orden

Usa los datos del curso: descárgalos antes con `uv run python datos/descargar.py`.
