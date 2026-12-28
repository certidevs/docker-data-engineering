# Una imagen para dos plataformas

La tienda se despliega en servidores `linux/amd64` y en equipos `linux/arm64`
con la misma etiqueta. `subir.sh` solo construye para `linux/arm64`: en los
servidores de 64 bits la imagen no arranca y hay que mantener dos flujos
distintos.

Consigue que `subir.sh` publique en el registro local una imagen con la
etiqueta `multi` para ambas plataformas, en un solo manifiesto. Compruébalo
con:

```bash
./comprobar.sh
```

## Pista

`docker buildx` construye varias plataformas en un solo comando con
`--platform` y las sube juntas con `--push`.
