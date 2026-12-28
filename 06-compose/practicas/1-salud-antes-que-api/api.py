import socket
import sys

try:
    with socket.create_connection(("db", 5432), timeout=2):
        print("Conexión con la base de datos establecida", flush=True)
except OSError:
    print("La base de datos aún no acepta conexiones", flush=True)
    sys.exit(1)
import time
while True:
    time.sleep(60)
