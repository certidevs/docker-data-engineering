import json
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer


class Doble(BaseHTTPRequestHandler):
    def do_POST(self):
        if self.path != "/engines/v1/chat/completions":
            return self.send_error(404)
        peticion = json.loads(self.rfile.read(int(self.headers["Content-Length"])))
        pregunta = peticion["messages"][-1]["content"]
        mensaje = {"role": "assistant", "content": f"Respuesta simulada a: {pregunta}"}
        datos = {"model": peticion["model"], "choices": [{"index": 0, "message": mensaje}]}
        self.send_response(200)
        self.send_header("Content-Type", "application/json")
        self.end_headers()
        self.wfile.write(json.dumps(datos).encode())


ThreadingHTTPServer(("0.0.0.0", 8000), Doble).serve_forever()
