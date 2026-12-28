# Chuleta de seguridad de contenedores

Las claves que endurecen un servicio y las órdenes para revisar imágenes.

## Endurecer en compose.yaml

| Clave | Qué hace |
|---|---|
| `user: "101"` | Ejecuta como un usuario numérico, no como root |
| `read_only: true` | Sistema de ficheros de solo lectura |
| `cap_drop: - ALL` | Quita todas las capabilities |
| `cap_add: - NET_BIND_SERVICE` | Devuelve solo la que necesites |
| `privileged: false` | No da acceso total al host |
| `secrets:` | Pasa un secreto sin escribirlo en el fichero |

## Dockerfile

| Instrucción | Qué hace |
|---|---|
| `USER app` | Ejecuta como ese usuario, no como root |
| `FROM ... AS final` | Etapa final sin las herramientas de construcción |
| `COPY --from=build ...` | Solo lo que la etapa final necesita |

## Revisar

| Orden | Qué hace |
|---|---|
| `docker scout cves tienda:1.0` | Vulnerabilidades conocidas de la imagen |
| `docker scout recommendations tienda:1.0` | Mejoras de tamaño y configuración |
| `docker image inspect tienda:1.0` | Usuario, puertos y etiquetas de la imagen |
| `cosign verify tienda:1.0` | Comprueba la firma de la imagen |
