import signal
import sys
import time


def parar(*_):
    print("SIGTERM recibido: cierro ordenadamente", flush=True)
    sys.exit(0)


signal.signal(signal.SIGTERM, parar)
print("Trabajando", flush=True)
while True:
    time.sleep(1)
