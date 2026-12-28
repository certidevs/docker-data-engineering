# Root y sistema de ficheros escribible

La portada de Brújula corre como root y con el sistema de ficheros del
contenedor escribible. Si alguien compromete la aplicación, tiene permisos de
administrador y puede escribir ficheros a su antojo. No hace falta nada de
eso para servir una página estática.

Consigue que la aplicación corra como un usuario sin privilegios y con el
sistema de ficheros de solo lectura, y que siga respondiendo. Compruébalo
con:

```bash
./comprobar.sh
```

## Pista

Crea el usuario en el `Dockerfile` con `USER`, y arranca el contenedor con
`--read-only`. Si la aplicación no escribe, no necesitas excepciones.
