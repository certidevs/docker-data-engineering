"""Prueba la base de datos de Brújula levantando un contenedor real.

Reproduce lo que hace Testcontainers: arranca PostgreSQL, espera a que
acepte conexiones y ejecuta una consulta. El punto delicado es el puerto
del host al que se publica el 5432 del contenedor.
"""
import subprocess
import sys
import time

NOMBRE = "practica-09-puerto"


def docker(*args, comprobar=True):
    return subprocess.run(["docker", *args], capture_output=True, text=True, check=comprobar)


def limpiar():
    subprocess.run(["docker", "rm", "-f", NOMBRE], capture_output=True)


def main():
    limpiar()
    try:
        docker(
            "run", "-d", "--name", NOMBRE,
            "-e", "POSTGRES_USER=brujula",
            "-e", "POSTGRES_PASSWORD=brujula",
            "-e", "POSTGRES_DB=tienda",
            "-p", "127.0.0.1:5432:5432",
            "postgres:18.7-alpine",
        )
    except subprocess.CalledProcessError:
        print("no se ha podido arrancar PostgreSQL: el puerto 5432 del host está ocupado", file=sys.stderr)
        return 1
    try:
        for _ in range(30):
            r = docker("exec", NOMBRE, "psql", "-v", "ON_ERROR_STOP=1",
                       "-U", "brujula", "-d", "tienda", "-tAc", "SELECT 1",
                       comprobar=False)
            if r.returncode == 0:
                break
            time.sleep(1)
        else:
            print("la base de datos no acepta conexiones", file=sys.stderr)
            return 1
        print("la base de datos responde: SELECT 1")
        return 0
    finally:
        limpiar()


if __name__ == "__main__":
    sys.exit(main())
