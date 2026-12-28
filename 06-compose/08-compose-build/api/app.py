import os
from http.server import BaseHTTPRequestHandler, HTTPServer

SALUDO = "Hola"


class Manejador(BaseHTTPRequestHandler):
    def do_GET(self):
        texto = f"{SALUDO} desde la API (entorno {os.environ['ENTORNO']})\n"
        self.send_response(200)
        self.send_header("Content-Type", "text/plain; charset=utf-8")
        self.end_headers()
        self.wfile.write(texto.encode())


HTTPServer(("0.0.0.0", 8000), Manejador).serve_forever()
