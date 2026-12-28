from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer


class Saludo(BaseHTTPRequestHandler):
    def do_GET(self):
        self.send_response(200)
        self.end_headers()
        self.wfile.write(b"hola\n")


ThreadingHTTPServer(("127.0.0.1", 8000), Saludo).serve_forever()
