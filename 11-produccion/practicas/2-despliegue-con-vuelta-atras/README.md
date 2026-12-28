# Despliegue con vuelta atrás

`desplegar.sh` construye la versión nueva, para la que estaba en marcha y
arranca la nueva sin comprobar que responde. La versión 2 incluida en la
práctica devuelve 500 en cada petición: al desplegarla, la tienda entera
queda caída y el script declara éxito.

Consigue que, si la versión nueva no pasa el healthcheck, el despliegue
vuelva a la versión que estaba en marcha y el script salga con error.
Compruébalo con:

```bash
./comprobar.sh
```

## Pista

Guarda la imagen que está en marcha con otra etiqueta antes de sustituirla.
Después de arrancar la nueva, espera a que responda 200 y, si no lo hace,
vuelve a arrancar la anterior.
