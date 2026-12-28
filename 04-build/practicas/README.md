# Prácticas

Cada práctica tiene su `README.md` con la situación, un punto de partida con un fallo real y un `comprobar.sh` que usa Docker de verdad. La solución está en `../soluciones/<nombre>`, junto a las demás de este módulo, y solo cambia los ficheros necesarios: desde la carpeta de la práctica, `./comprobar.sh ../soluciones/<nombre>` comprueba esa solución. Para ejecutar las comprobaciones de un módulo, usa el flujo de GitHub o corre los `comprobar.sh` uno a uno.

- [1-capa-que-no-usa-cache](1-capa-que-no-usa-cache/): Una imagen que reinstala las dependencias en cada cambio de código
- [2-etapas-y-peso](2-etapas-y-peso/): Pasar a varias etapas y quedar por debajo de un tamaño dado
