import signal
import sys
import time


def cerrar(signum, frame):
    print("recibida SIGTERM: cerrando conexiones", flush=True)
    sys.exit(0)


signal.signal(signal.SIGTERM, cerrar)
print("en marcha", flush=True)
while True:
    time.sleep(1)
