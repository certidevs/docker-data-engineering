# Prácticas

Cada práctica tiene su `README.md` con la situación, un punto de partida con un fallo real y un `comprobar.sh` que usa Docker de verdad. La solución está en `../soluciones/<nombre>`, junto a las demás de este módulo, y solo cambia los ficheros necesarios: desde la carpeta de la práctica, `./comprobar.sh ../soluciones/<nombre>` comprueba esa solución. Para ejecutar las comprobaciones de un módulo, usa el flujo de GitHub o corre los `comprobar.sh` uno a uno.

- [1-puerto-equivocado](1-puerto-equivocado/): Un `docker run` que publica el puerto equivocado
- [2-digest-version-exacta](2-digest-version-exacta/): Dejar en marcha una versión exacta de una imagen y demostrarla por su digest
