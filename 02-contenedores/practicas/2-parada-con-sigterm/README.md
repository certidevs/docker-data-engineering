# Parar sin que te maten

El trabajador de Brújula ignora la señal de parada y sigue en su lote de diez
segundos. Cuando le pides que pare, Docker espera unos segundos y lo mata con
SIGKILL: el trabajo en curso se pierde y el código de salida es 137.

Consigue que al recibir SIGTERM termine el lote, registre que lo hace y salga
con código 0, antes de que Docker recurra a SIGKILL. Compruébalo con:

```bash
./comprobar.sh
```

## Pista

Registra un manejador para SIGTERM y comprueba la señal entre los intervalos
cortos de espera del bucle.
