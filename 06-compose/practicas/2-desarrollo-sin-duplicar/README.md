# Desarrollo sin duplicar el fichero base

El fichero de desarrollo de Brújula repite la definición de la API y no monta
el código en local: al editar `mensaje.txt` la respuesta no cambia hasta
reconstruir la imagen. Un fichero de desarrollo debe añadir solo lo que
cambia: montar el código para ver los cambios al instante y un puerto extra
para probar sin tocar el de producción.

Consigue un `compose.dev.yaml` que, combinado con `compose.yaml`, monte el
código en local y publique también el puerto 8001, sin repetir `build` ni
`image`. Compruébalo con:

```bash
./comprobar.sh
```

## Pista

En un fichero de override, los `volumes` y los `ports` se añaden a los del
fichero base. El bind mount debe apuntar a la carpeta de la práctica.
