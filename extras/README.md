# Piezas para llevarte a tu proyecto

Piezas listas para copiar a un proyecto propio, con sus pruebas. No dependen
de Docker salvo el esqueleto, que también trae su `Dockerfile` y su
`compose.yaml`.

| Pieza | Qué hace |
|---|---|
| [`cliente-docker/`](cliente-docker/) | Ejecuta órdenes de `docker` con reintentos y registro |
| [`evaluador-dockerfile/`](evaluador-dockerfile/) | Revisa un Dockerfile y escribe un informe |
| [`esqueleto-app/`](esqueleto-app/) | Una aplicación pequeña con salud y productos, lista para empaquetar |

Las pruebas usan un cliente falso: no llaman al motor ni gastan nada.

```bash
uv run --group comprobacion python -m pytest extras/ -q
```
