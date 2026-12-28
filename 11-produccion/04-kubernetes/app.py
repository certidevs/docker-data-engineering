import os
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

import redis

almacen = redis.Redis(host="redis", decode_responses=True)
VERSION = "1"


class Tienda(BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path == "/fallo":
            os._exit(1)
        if self.path == "/salud":
            almacen.ping()
            return self.responder("ok")
        visitas = almacen.incr("visitas")
        self.responder(f"version {VERSION}, visitas: {visitas}")

    def responder(self, texto):
        self.send_response(200)
        self.send_header("Content-Type", "text/plain; charset=utf-8")
        self.end_headers()
        self.wfile.write((texto + "\n").encode())


ThreadingHTTPServer(("0.0.0.0", 8000), Tienda).serve_forever()
