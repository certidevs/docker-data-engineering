from pathlib import Path

import psycopg


def leer_secreto(nombre):
    return Path("/run/secrets", nombre).read_text(encoding="utf-8").strip()


with psycopg.connect(host="db", user="postgres", password=leer_secreto("db_password")) as con:
    base = con.execute("select current_database()").fetchone()[0]
    print(f"Conectado a la base {base} con la clave leída de /run/secrets")
