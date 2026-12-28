# Dos etapas y menos peso

La imagen de Brújula trae el compilador y todo lo que se instaló para
construirla, aunque en ejecución no hace falta nada de eso. Pesa casi el
doble de lo que debería y arranca con herramientas que solo sirven para
construir.

Consigue una imagen con varias etapas que pese menos de 200 MB, sin
herramientas de compilación en la imagen final, y que la aplicación siga
respondiendo. Compruébalo con:

```bash
./comprobar.sh
```

## Pista

Compila e instala en una etapa de construcción y copia a la etapa final solo
lo que la aplicación necesita en ejecución. Hay bases sin shell ni
compiladores para la etapa final.
