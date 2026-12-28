# Una clave que ha quedado en una capa

La clave de Brújula se pasa como `ARG` y queda escrita en `/clave.txt` dentro
de la imagen. Cualquiera que descargue la imagen puede leerla, aunque el
contenedor nunca la use: los `ARG` y los ficheros que escribes en un `RUN`
quedan en el historial de capas.

Consigue que la construcción reciba la clave como secreto de build y que la
clave ya no aparezca en ninguna capa ni en el historial de la imagen.
Compruébalo con:

```bash
./comprobar.sh
```

## Pista

Con `RUN --mount=type=secret,id=clave` la clave está disponible solo durante
ese paso, en `/run/secrets/clave`. Usa lo que necesites y no la escribas en
ningún fichero de la imagen.
