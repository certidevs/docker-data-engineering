# El contenedor que se para solo

El trabajador de Brújula procesa un lote y termina. El contenedor se para
nada más arrancar y el resto del día no hay nadie procesando. Un contenedor
vive mientras vive su proceso principal: si el programa sale, el contenedor
se apaga aunque lo hayas arrancado en segundo plano.

Consigue que el trabajador procese lotes de forma continua y que el
contenedor siga en marcha. Compruébalo con:

```bash
./comprobar.sh
```

## Pista

Mira `docker ps -a` y `docker logs` para confirmar que el proceso terminó
solo, y piensa en qué debe hacer el bucle principal del programa.
