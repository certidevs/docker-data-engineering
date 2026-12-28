import json
import sys
import urllib.request

peticion = urllib.request.Request(
    "http://modelo:8000/v1/chat/completions",
    data=json.dumps({"model": "falso", "messages": [{"role": "user", "content": "hola"}]}).encode(),
    headers={"Content-Type": "application/json"},
)
try:
    with urllib.request.urlopen(peticion, timeout=3) as respuesta:
        cuerpo = json.loads(respuesta.read().decode())
except Exception as error:
    print(f"el modelo aún no responde: {error}", flush=True)
    sys.exit(1)
print(f"respuesta recibida: {cuerpo['choices'][0]['message']['content']}", flush=True)
