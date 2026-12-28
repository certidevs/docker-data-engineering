# Registros que crecen sin fin

El servicio de Brújula escribe un registro cada segundo y su controlador de
registros no tiene límite: el disco se llena con los registros de un servicio
que no para de escribir. No hace falta cambiar el programa, hay que limitar
los registros en el propio servicio.

Consigue que `compose.yaml` limite el tamaño y el número de ficheros de
registro del servicio. Compruébalo con:

```bash
./comprobar.sh
```

## Pista

El bloque `logging` con el controlador `json-file` acepta `max-size` y
`max-file`. Confirma después con `docker inspect` que el contenedor lleva
esa configuración.
