"""Descarga el laboratorio de Brújula y lo deja en esta carpeta.

Uso, desde la carpeta del repositorio:

    uv run python datos/descargar.py

Baja brujula-docker.zip, lo descomprime en datos/brujula-docker/ y comprueba
que trae el compose.yaml y los datos CSV. Si ya está descargado, no vuelve a
bajar nada.
"""

import shutil
import sys
import tempfile
import urllib.request
import zipfile
from pathlib import Path

URL = "https://files.certidevs.com/downloads/b019fbea77f46c89/brujula-docker.zip"
AQUI = Path(__file__).resolve().parent
ZIP = AQUI / "brujula-docker.zip"
DESTINO = AQUI / "brujula-docker"
FICHEROS = [
    "compose.yaml",
    "datos/productos.csv",
    "datos/pedidos.csv",
    "init/01-esquema-y-datos.sql",
]


def descargar() -> None:
    if ZIP.exists():
        print(f"Ya está descargado: {ZIP.name}")
        return
    print("Descargando brujula-docker.zip...")
    with urllib.request.urlopen(URL) as respuesta, ZIP.open("wb") as destino:
        shutil.copyfileobj(respuesta, destino)


def descomprimir() -> None:
    if DESTINO.is_dir() and (DESTINO / "compose.yaml").exists():
        print(f"Ya está descomprimido: {DESTINO.name}/")
        return
    with tempfile.TemporaryDirectory() as temporal:
        with zipfile.ZipFile(ZIP) as archivo:
            archivo.extractall(temporal)
        if not (Path(temporal) / "compose.yaml").exists():
            sys.exit("El zip no contiene compose.yaml: revisa la descarga.")
        if DESTINO.exists():
            shutil.rmtree(DESTINO)
        shutil.copytree(temporal, DESTINO)
    print(f"  {DESTINO.relative_to(AQUI.parent)}/")


def comprobar() -> None:
    faltan = [nombre for nombre in FICHEROS if not (DESTINO / nombre).exists()]
    if faltan:
        sys.exit("Faltan ficheros del laboratorio: " + ", ".join(faltan))
    print(f"Listo: {len(FICHEROS)} ficheros comprobados en {DESTINO.relative_to(AQUI.parent)}/")


if __name__ == "__main__":
    descargar()
    descomprimir()
    comprobar()
