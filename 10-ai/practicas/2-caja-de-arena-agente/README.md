# La caja de arena del agente

El agente de Brújula ejecuta código sugerido por un modelo y hoy tiene
montada la carpeta de la práctica entera, en escritura, y puede salir a
internet. Si el código que ejecuta es malicioso, puede borrar ficheros o
filtrar datos sin que nadie se entere.

Consigue que el agente vea solo la carpeta `datos` en `/datos`, de solo
lectura, y que no pueda salir a internet. Compruébalo con:

```bash
./comprobar.sh
```

## Pista

Montar `./datos:/datos:ro` y poner el servicio en una red con
`internal: true` le corta la salida a internet por la red del contenedor.
