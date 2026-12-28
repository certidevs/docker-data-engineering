# Un servicio que no espera al modelo

El cliente de Brújula consulta un modelo compatible con la API de OpenAI
nada más arrancar, pero el modelo tarda unos segundos en cargar. El cliente
prueba una sola vez y sale con error si el modelo aún no escucha. El
servidor falso incluido en la práctica tarda seis segundos en responder,
como un modelo de verdad.

Consigue que el cliente reciba la respuesta cuando el modelo esté listo,
sin cambiar lo que hace el cliente. Compruébalo con:

```bash
./comprobar.sh
```

## Pista

El modelo expone `GET /health` solo cuando ya acepta peticiones. Declara un
healthcheck en `modelo` y espera a ese estado en `cliente`.
