# Prácticas

Cada práctica tiene su `README.md` con la situación, un punto de partida con un fallo real y un `comprobar.sh` que usa Docker de verdad. La solución está en `../soluciones/<nombre>`, junto a las demás de este módulo, y solo cambia los ficheros necesarios: desde la carpeta de la práctica, `./comprobar.sh ../soluciones/<nombre>` comprueba esa solución. Para ejecutar las comprobaciones de un módulo, usa el flujo de GitHub o corre los `comprobar.sh` uno a uno.

- [1-salud-antes-que-api](1-salud-antes-que-api/): La API arranca antes que la base: healthcheck y `depends_on`
- [2-desarrollo-sin-duplicar](2-desarrollo-sin-duplicar/): Un fichero de desarrollo que añade recarga y puerto sin repetir el de base
