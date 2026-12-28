# Dos etiquetas, un mismo digest

`subir.sh` construye la portada de Brújula y sube una sola etiqueta al
registro local. La tienda necesita publicar la misma imagen con dos nombres:
uno corto para los despliegues y otro con la versión, sin construir dos
veces ni correr el riesgo de que las dos etiquetas apunten a contenido
distinto.

Consigue que `subir.sh` deje en el registro local la imagen con las etiquetas
`1` y `v1.0`, ambas con el mismo digest. Compruébalo con:

```bash
./comprobar.sh
```

## Pista

Una etiqueta es solo un alias del mismo manifiesto. Etiqueta la imagen dos
veces antes de subir, o sube una y luego etiqueta y sube la otra.
