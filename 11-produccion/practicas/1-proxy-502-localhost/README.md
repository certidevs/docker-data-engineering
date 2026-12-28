# El proxy devuelve 502

El proxy inverso de Brújula devuelve 502 en cada petición aunque la API
responde bien cuando se la consulta directamente. El `nginx.conf` del proxy
reenvía a `localhost:8000`, pero dentro de un contenedor `localhost` es el
propio contenedor, no el servicio de la API.

Consigue que el proxy reenvíe a la API y que la respuesta sea 200 con el
contenido de la API. Compruébalo con:

```bash
./comprobar.sh
```

## Pista

En la red de Compose, los servicios se encuentran por su nombre de servicio.
