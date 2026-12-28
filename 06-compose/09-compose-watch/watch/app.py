from functools import partial
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer

SALUDO = "Hola"


class Manejador(SimpleHTTPRequestHandler):
    def do_GET(self):
        if self.path != "/saludo":
            return super().do_GET()
        self.send_response(200)
        self.end_headers()
        self.wfile.write(f"{SALUDO} desde la API\n".encode())


servidor = ThreadingHTTPServer(("0.0.0.0", 8000), partial(Manejador, directory="web"))
print("Servidor escuchando en el puerto 8000", flush=True)
servidor.serve_forever()
