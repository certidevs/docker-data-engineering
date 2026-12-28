import signal
import time

signal.signal(signal.SIGTERM, signal.SIG_IGN)

print("Trabajando en el lote 1", flush=True)
while True:
    time.sleep(10)
