# La API arranca antes que la base

La API de Brújula se conecta a la base de datos nada más arrancar y sale si
no responde. Con `depends_on` a secas, Compose arranca ambos servicios a la
vez y la API muere casi siempre, aunque un segundo después la base estaría
lista. Reintentar a mano no es una solución: hay que declarar que la base
esté sana.

Consigue que la API se quede en marcha esperando a que la base acepte
conexiones. Compruébalo con:

```bash
./comprobar.sh
```

## Pista

Declara un healthcheck en `db` y usa `depends_on` con `condition`.
