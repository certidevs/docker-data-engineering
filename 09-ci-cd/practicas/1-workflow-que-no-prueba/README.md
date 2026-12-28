# Un workflow que construye pero no prueba

El workflow de Brújula construye la imagen y termina: si la aplicación no
arranca o sirve otra cosa, el despliegue avanza igual. Construir no es
probar. Hay un script, `prueba.sh`, que arranca la imagen y comprueba que
sirve la API, pero nadie lo ejecuta en el flujo.

Consigue que el workflow ejecute `prueba.sh` después de construir, y que la
prueba pase también en tu equipo. Compruébalo con:

```bash
./comprobar.sh
```

## Pista

Añade un paso al job después de `docker build` que ejecute `./prueba.sh`.
