# Los pedidos se pierden al recrear la base

La base de datos de Brújula guarda los pedidos en el sistema de ficheros del
contenedor. Cada vez que recreas el servicio, los pedidos desaparecen: la
capa del contenedor es efímera y no es un sitio para datos que deben durar.

Consigue que los pedidos sobrevivan a una parada y un arranque del servicio
con `docker compose`. Compruébalo con:

```bash
./comprobar.sh
```

## Pista

Define un volumen para la carpeta de datos de PostgreSQL y montalo en el
servicio. Piensa en qué debe pasar si haces `down` sin `-v`.
