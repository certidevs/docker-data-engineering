import json
import time
from http.server import BaseHTTPRequestHandler, HTTPServer

time.sleep(6)

class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path == "/health":
            self.send_response(200)
            self.end_headers()
            self.wfile.write(b"ok")
        else:
            self.send_response(404)
            self.end_headers()

    def do_POST(self):
        if self.path != "/v1/chat/completions":
            self.send_response(404)
            self.end_headers()
            return
        longitud = int(self.headers.get("Content-Length", "0"))
        self.rfile.read(longitud)
        cuerpo = json.dumps({
            "choices": [{"message": {"role": "assistant", "content": "Hola desde el modelo"}}]
        }).encode()
        self.send_response(200)
        self.send_header("Content-Type", "application/json")
        self.end_headers()
        self.wfile.write(cuerpo)

    def log_message(self, *args):
        pass

HTTPServer(("0.0.0.0", 8000), Handler).serve_forever()
