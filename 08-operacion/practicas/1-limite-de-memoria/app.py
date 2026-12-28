import time

datos = []
try:
    while True:
        datos.append("x" * 8 * 1024 * 1024)
        print(f"consumidos {len(datos) * 8} MB", flush=True)
        time.sleep(0.1)
except MemoryError:
    print("sin memoria", flush=True)
