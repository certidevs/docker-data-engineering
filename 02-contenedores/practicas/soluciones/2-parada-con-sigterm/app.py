import signal
import time

parar = False

def manejar_sigterm(signum, frame):
    global parar
    parar = True

signal.signal(signal.SIGTERM, manejar_sigterm)

print("Trabajando en el lote 1", flush=True)
while not parar:
    time.sleep(0.2)
print("Terminando limpiamente", flush=True)
