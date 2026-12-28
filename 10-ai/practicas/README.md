# Prácticas

Cada práctica tiene su `README.md` con la situación, un punto de partida con un fallo real y un `comprobar.sh` que usa Docker de verdad. La solución está en `../soluciones/<nombre>`, junto a las demás de este módulo, y solo cambia los ficheros necesarios: desde la carpeta de la práctica, `./comprobar.sh ../soluciones/<nombre>` comprueba esa solución. Para ejecutar las comprobaciones de un módulo, usa el flujo de GitHub o corre los `comprobar.sh` uno a uno.

- [1-espera-al-modelo](1-espera-al-modelo/): Un servicio que llama a un modelo y no espera a que esté listo
- [2-caja-de-arena-agente](2-caja-de-arena-agente/): Limitar qué carpeta ve y a qué red sale un contenedor que ejecuta código de un agente
