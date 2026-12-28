# Una versión exacta por su digest

`arrancar.sh` deja en marcha `python:3.14-slim` por su etiqueta. Una etiqueta
es un nombre mutable: Docker puede descargar otro contenido para el mismo
nombre sin que tu script cambie. Para reproducir un despliegue tal cual,
fija la imagen por su digest.

Consigue que el contenedor arranque con la imagen fijada por digest y que
`docker image inspect` confirme el mismo digest. Compruébalo con:

```bash
./comprobar.sh
```

## Pista

Busca el digest con `docker image inspect` y usa la referencia
`python:3.14-slim@sha256:...` en `arrancar.sh`.
