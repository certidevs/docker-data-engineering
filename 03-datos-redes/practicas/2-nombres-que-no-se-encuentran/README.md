# Dos contenedores que no se encuentran

La aplicación `web` de Brújula intenta conectar con la base de datos usando
su nombre de servicio, `bd`, pero no consigue resolverlo. Los dos servicios
están en el mismo proyecto de Compose, así que el fallo no es la orden de
arranque: es la red a la que pertenece cada uno.

Consigue que `web` resuelva `bd` y abra la conexión. Compruébalo con:

```bash
./comprobar.sh
```

## Pista

En una red definida por Compose, el nombre del servicio funciona como nombre
de host solo para los contenedores de esa red.
