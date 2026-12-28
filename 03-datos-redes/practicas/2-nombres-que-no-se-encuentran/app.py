import socket
import time

for intento in range(30):
    try:
        with socket.create_connection(("bd", 5432), timeout=2):
            print("Conexión con bd establecida", flush=True)
            break
    except OSError:
        if intento == 29:
            print("No se puede resolver bd", flush=True)
        time.sleep(1)
while True:
    time.sleep(60)
