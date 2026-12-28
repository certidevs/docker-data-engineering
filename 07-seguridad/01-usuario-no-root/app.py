import os
from datetime import datetime
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

PUERTO = int(os.environ.get("PUERTO", "8000"))
REGISTRO = "/app/datos/visitas.log"


class Visitas(BaseHTTPRequestHandler):
    def do_GET(self):
        with open(REGISTRO, "a", encoding="utf-8") as f:
            f.write(datetime.now().isoformat(timespec="seconds") + "\n")
        with open(REGISTRO, encoding="utf-8") as f:
            total = len(f.readlines())
        self.send_response(200)
        self.end_headers()
        self.wfile.write(f"Visita {total}, proceso con UID {os.getuid()}\n".encode())


ThreadingHTTPServer(("0.0.0.0", PUERTO), Visitas).serve_forever()
