# Docker: código, datos y prácticas

Material de trabajo del [curso de Docker](https://campus.certidevs.com/catalogo/cursos/certificado-completo-docker)
de CertiDevs.

Aquí está el material de trabajo del curso: los `Dockerfile`, los
`compose.yaml` y los programas de cada lección, ejecutables de principio a
fin con el laboratorio de Brújula, y algún extra para practicar. **No
sustituye al curso**: las explicaciones, las capturas y los retos evaluables
están en el campus.

## Cómo empezar

Necesitas [uv](https://docs.astral.sh/uv/) y Docker Desktop (o el motor de
Docker) instalado. Desde esta carpeta:

```bash
# Crea el entorno y baja Python y las bibliotecas
uv sync

# Descarga y descomprime el laboratorio de Brújula en datos/
uv run python datos/descargar.py
```

Cada lección es una carpeta `NN-nombre` con sus ficheros, los mismos que
enseña la lección, y con `ordenes.sh`: todas sus órdenes, en orden, para
copiarlas de una en una en tu terminal. La explicación está en la lección del
curso.

## Qué hay dentro

| Módulo | Lecciones | Carpeta |
|---|---|---|
| 1. Introducción y entorno | 5 | [`01-introduccion-entorno`](01-introduccion-entorno/) |
| 2. Contenedores | 6 | [`02-contenedores`](02-contenedores/) |
| 3. Datos y redes | 5 | [`03-datos-redes`](03-datos-redes/) |
| 4. Build | 11 | [`04-build`](04-build/) |
| 5. Registros | 6 | [`05-registros`](05-registros/) |
| 6. Docker Compose | 13 | [`06-compose`](06-compose/) |
| 7. Seguridad | 6 | [`07-seguridad`](07-seguridad/) |
| 8. Operación | 8 | [`08-operacion`](08-operacion/) |
| 9. CI/CD | 4 | [`09-ci-cd`](09-ci-cd/) |
| 10. IA | 7 | [`10-ai`](10-ai/) |
| 11. Producción | 4 | [`11-produccion`](11-produccion/) |

## Extras para practicar

Cada módulo termina con su carpeta `practicas/`: dos prácticas nuevas,
distintas de las de la lección, con el enunciado al principio y las
comprobaciones al final que fallan hasta que las resuelves. Sus soluciones
están en `practicas/soluciones/<nombre>/`, junto a las demás de ese módulo:
desde la carpeta de la práctica, `./comprobar.sh ../soluciones/<nombre>`
comprueba la solución. Además:

| Módulo | Además |
|---|---|
| 1. Introducción y entorno | [`chuleta.md`](01-introduccion-entorno/chuleta.md) de órdenes básicas |
| 4. Build | [`chuleta.md`](04-build/chuleta.md) de construcción de imágenes |
| 6. Docker Compose | [`chuleta.md`](06-compose/chuleta.md) de `compose.yaml` |
| 7. Seguridad | [`chuleta.md`](07-seguridad/chuleta.md) de endurecimiento |
| 8. Operación | [`chuleta.md`](08-operacion/chuleta.md) de diagnóstico |
| Todas | [`extras/`](extras/) con piezas para llevarte a tu proyecto |

## Comprobar el repositorio

```bash
uv sync --group comprobacion
uv run python datos/descargar.py
uv run --group comprobacion python -m pytest extras/ -q
```

El flujo de GitHub hace lo mismo: comprueba que el código compila, descarga
el laboratorio y ejecuta las pruebas y las soluciones de las prácticas. No
llama a ningún modelo ni gasta saldo: las pruebas usan respuestas escritas a
mano. Los ejemplos que usan un modelo de IA corren en tu equipo con Docker
Model Runner, no contra una API de pago.

## Licencia

MIT. Mira [`LICENSE`](LICENSE).
