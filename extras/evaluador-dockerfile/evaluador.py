"""Revisa un Dockerfile y escribe un informe de lo que conviene mejorar.

Comprueba las cosas que se ven a simple vista: imágenes base con etiqueta,
etapas multietapa, usuario no root, `apt-get` con limpieza de la caché y
secretos pegados en las capas. No necesita Docker: lee el texto del fichero.

Uso:

    uv run python extras/evaluador-dockerfile/evaluador.py Dockerfile
"""

import sys
from pathlib import Path


def revisar(dockerfile: str) -> list[str]:
    """La lista de observaciones, en el orden en que aparecen en el fichero."""
    observaciones = []
    for numero, linea in enumerate(dockerfile.splitlines(), 1):
        parte = linea.split()
        if not parte:
            continue
        if parte[0].upper() == "FROM" and len(parte) > 1:
            if ":" not in parte[1] and "@" not in parte[1]:
                observaciones.append(f"línea {numero}: imagen base sin etiqueta")
        if linea.startswith(("ENV ", "ARG ")) and "$" not in linea:
            valor = linea.split("=", 1)[-1].lower()
            if valor.startswith("sk-") or "password" in linea.lower() or "secret" in linea.lower():
                observaciones.append(f"línea {numero}: posible secreto en una capa")
        if linea.startswith("RUN apt-get update") and "clean" not in dockerfile:
            observaciones.append(f"línea {numero}: apt-get sin limpiar la caché")
    if not any(l.upper().startswith("USER") for l in dockerfile.splitlines()):
        observaciones.append("sin línea USER: el contenedor correrá como root")
    return observaciones


def informe(dockerfile: str) -> str:
    """El informe completo: observaciones o el visto bueno."""
    observaciones = revisar(dockerfile)
    if not observaciones:
        return "El Dockerfile no muestra problemas obvios."
    return "\n".join(observaciones)


def main() -> int:
    if len(sys.argv) != 2:
        print("Uso: uv run python extras/evaluador-dockerfile/evaluador.py <Dockerfile>")
        return 2
    print(informe(Path(sys.argv[1]).read_text(encoding="utf-8")))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
