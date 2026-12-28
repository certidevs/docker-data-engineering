"""Esqueleto de una aplicación pequeña para meter en un contenedor.

Solo usa la biblioteca estándar: sirve la portada de la tienda y una
comprobación de salud. Arranca con `uv run python app.py` o con el Dockerfile
de esta carpeta.
"""

import os
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

PRODUCTOS = [
    {"id": 101, "nombre": "Botas", "precio": 89.90},
    {"id": 104, "nombre": "Mochila", "precio": 59.50},
    {"id": 107, "nombre": "Bastones", "precio": 34.90},
]


def buscar_producto(productos: list[dict], identificador: int) -> dict | None:
    """El producto con ese identificador, o `None` si no existe."""
    for producto in productos:
        if producto["id"] == identificador:
            return producto
    return None


def precio_medio(productos: list[dict]) -> float:
    """El precio medio de la lista, redondeado a dos decimales."""
    if not productos:
        return 0.0
    return round(sum(p["precio"] for p in productos) / len(productos), 2)


class Manejador(BaseHTTPRequestHandler):
    """Responde a /salud y a /productos."""

    def do_GET(self) -> None:
        if self.path == "/salud":
            cuerpo = b"ok\n"
        elif self.path == "/productos":
            cuerpo = ("\n".join(f"{p['id']} {p['nombre']} {p['precio']:.2f}" for p in PRODUCTOS) + "\n").encode()
        else:
            self.send_response(404)
            self.end_headers()
            return
        self.send_response(200)
        self.send_header("Content-Type", "text/plain; charset=utf-8")
        self.end_headers()
        self.wfile.write(cuerpo)


if __name__ == "__main__":
    puerto = int(os.environ.get("PUERTO", "8000"))
    ThreadingHTTPServer(("0.0.0.0", puerto), Manejador).serve_forever()
