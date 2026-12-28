# Un proceso que se come la memoria

El trabajador de Brújula acumula datos sin liberar nada y crece sin parar.
Sin límite, acaban comiéndose la RAM de la máquina y tumbando todo lo demás.
Un límite de memoria no resuelve la fuga, pero la contiene en el contenedor
que la causa.

Consigue que `compose.yaml` limite la memoria del servicio y que quede
constancia de que el proceso ha sido matado por ese límite, no por un error
del programa. Compruébalo con:

```bash
./comprobar.sh
```

## Pista

`deploy.resources.limits.memory` en el servicio. Comprueba después con
`docker inspect` el estado `OOMKilled` y el código de salida.
