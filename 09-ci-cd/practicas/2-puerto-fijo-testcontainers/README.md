# Una prueba con puerto fijo

`prueba.py` levanta PostgreSQL para probar la base de datos de Brújula y
publica el puerto 5432 en el host, fijo. En una máquina donde el 5432 ya
está ocupado, la prueba falla antes de empezar, aunque la base de datos sea
correcta. Testcontainers evita esto publicando el puerto en un puerto libre
del host y diciendo a la prueba cuál ha sido.

Consigue que `prueba.py` funcione aunque el puerto 5432 del host esté
ocupado. Compruébalo con:

```bash
./comprobar.sh
```

## Pista

Publica el puerto con `127.0.0.1::5432` (doble dos puntos) y pregunta a
Docker con `docker port` cuál ha sido el puerto libre asignado.
