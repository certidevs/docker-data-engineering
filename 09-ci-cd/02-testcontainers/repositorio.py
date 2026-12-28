def crear_esquema(conexion):
    conexion.execute("""
        CREATE TABLE IF NOT EXISTS productos (
            nombre text PRIMARY KEY,
            precio numeric(8, 2) NOT NULL CHECK (precio > 0)
        )
    """)


def guardar(conexion, nombre, precio):
    conexion.execute(
        """
        INSERT INTO productos (nombre, precio) VALUES (%s, %s)
        ON CONFLICT (nombre) DO UPDATE SET precio = EXCLUDED.precio
        """,
        (nombre, precio),
    )


def listar(conexion):
    return conexion.execute("SELECT nombre, precio FROM productos ORDER BY nombre").fetchall()
