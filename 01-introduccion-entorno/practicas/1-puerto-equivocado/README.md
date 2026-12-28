# El puerto equivocado

La portada de Brújula escucha en el puerto 8000 dentro del contenedor, pero
`arrancar.sh` publica otro puerto del contenedor. Desde fuera no responde nada:
si miras los registros verás que la aplicación arrancó bien, así que el fallo
está en la orden de arranque, no en la aplicación.

Consigue que la aplicación responda en `http://127.0.0.1:<puerto>/` con el
puerto que elijas en `PUERTO_HOST`. Compruébalo con:

```bash
./comprobar.sh
```

## Pista

En `-p`, el primer número es el puerto del host y el segundo el del contenedor.
