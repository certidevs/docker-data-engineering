from http.server import BaseHTTPRequestHandler, HTTPServer

PRODUCTOS = ["Botas Aneto", "Forro polar Gredos"]


def resumen():
    return f"{len(PRODUCTOS)} productos: {', '.join(PRODUCTOS)}"


class Manejador(BaseHTTPRequestHandler):
    def do_GET(self):
        self.send_response(200)
        self.send_header("Content-Type", "text/plain; charset=utf-8")
        self.end_headers()
        self.wfile.write(resumen().encode() + b"\n")


if __name__ == "__main__":
    HTTPServer(("0.0.0.0", 8000), Manejador).serve_forever()
