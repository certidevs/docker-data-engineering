# Prácticas

Cada práctica tiene su `README.md` con la situación, un punto de partida con un fallo real y un `comprobar.sh` que usa Docker de verdad. La solución está en `../soluciones/<nombre>`, junto a las demás de este módulo, y solo cambia los ficheros necesarios: desde la carpeta de la práctica, `./comprobar.sh ../soluciones/<nombre>` comprueba esa solución. Para ejecutar las comprobaciones de un módulo, usa el flujo de GitHub o corre los `comprobar.sh` uno a uno.

- [1-proxy-502-localhost](1-proxy-502-localhost/): Un proxy inverso que devuelve 502 porque apunta a `localhost`
- [2-despliegue-con-vuelta-atras](2-despliegue-con-vuelta-atras/): Actualizar una versión con vuelta atrás si la nueva no pasa el healthcheck
