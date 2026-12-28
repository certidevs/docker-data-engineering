import json
import os
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path

import psycopg
import redis

CLAVE = Path("/run/secrets/db_password").read_text().strip()
cache = redis.Redis(host=os.environ["REDIS_HOST"], decode_responses=True)


def productos():
    with psycopg.connect(host=os.environ["DB_HOST"], dbname="tienda", user="tienda", password=CLAVE) as conexion:
        filas = conexion.execute("SELECT nombre, precio FROM productos ORDER BY id").fetchall()
    return [{"nombre": nombre, "precio": float(precio)} for nombre, precio in filas]


class Manejador(BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path == "/salud":
            return self.responder({"estado": "ok"})
        visitas = cache.incr("visitas")
        self.responder({"visitas": visitas, "productos": productos()})

    def responder(self, datos):
        cuerpo = json.dumps(datos, ensure_ascii=False).encode()
        self.send_response(200)
        self.send_header("Content-Type", "application/json; charset=utf-8")
        self.end_headers()
        self.wfile.write(cuerpo + b"\n")


ThreadingHTTPServer(("0.0.0.0", 8000), Manejador).serve_forever()
