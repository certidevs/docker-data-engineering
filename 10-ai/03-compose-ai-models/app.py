import json
import os
import urllib.error
import urllib.parse
import urllib.request
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

URL = os.environ["LLM_URL"].rstrip("/") + "/chat/completions"
MODELO = os.environ["LLM_MODEL"]


def preguntar(texto):
    cuerpo = {"model": MODELO, "messages": [{"role": "user", "content": texto}]}
    peticion = urllib.request.Request(
        URL, data=json.dumps(cuerpo).encode(), headers={"Content-Type": "application/json"}
    )
    with urllib.request.urlopen(peticion, timeout=60) as respuesta:
        return json.load(respuesta)["choices"][0]["message"]["content"]


class Manejador(BaseHTTPRequestHandler):
    def do_GET(self):
        consulta = urllib.parse.parse_qs(urllib.parse.urlparse(self.path).query)
        pregunta = consulta.get("q", [""])[0]
        if not pregunta:
            return self.responder(400, {"error": "falta el parámetro q"})
        try:
            self.responder(200, {"modelo": MODELO, "respuesta": preguntar(pregunta)})
        except (urllib.error.URLError, TimeoutError) as fallo:
            self.responder(502, {"error": f"el modelo no responde: {fallo}"})

    def responder(self, estado, datos):
        self.send_response(estado)
        self.send_header("Content-Type", "application/json; charset=utf-8")
        self.end_headers()
        self.wfile.write(json.dumps(datos, ensure_ascii=False).encode() + b"\n")


ThreadingHTTPServer(("0.0.0.0", 8000), Manejador).serve_forever()
