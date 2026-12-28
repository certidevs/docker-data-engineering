# Una imagen que reinstala todo

Cada cambio de una línea en `app.py` reconstruye la capa de dependencias y
descarga todo de nuevo. La imagen tarda minutos en construirse aunque el
cambio sea trivial. El problema no es la red ni la máquina: es el orden de
las instrucciones del `Dockerfile`.

Consigue que, al cambiar solo `app.py`, la capa que instala las dependencias
salga de la caché. Compruébalo con:

```bash
./comprobar.sh
```

## Pista

La caché se invalida desde la primera capa cuyo contexto cambia. Copia
primero lo que cambia poco y después lo que cambia a menudo.
