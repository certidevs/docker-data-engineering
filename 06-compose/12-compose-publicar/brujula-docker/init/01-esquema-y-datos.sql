CREATE TABLE productos (
    producto_id INTEGER PRIMARY KEY,
    producto TEXT NOT NULL,
    categoria TEXT NOT NULL,
    precio NUMERIC(10, 2) NOT NULL CHECK (precio >= 0),
    coste NUMERIC(10, 2) NOT NULL CHECK (coste >= 0)
);

CREATE TABLE clientes (
    cliente_id INTEGER PRIMARY KEY,
    nombre TEXT NOT NULL,
    ciudad TEXT NOT NULL,
    fecha_alta DATE NOT NULL,
    captacion TEXT NOT NULL
);

CREATE TABLE pedidos (
    pedido_id INTEGER PRIMARY KEY,
    cliente_id INTEGER NOT NULL REFERENCES clientes (cliente_id),
    fecha TIMESTAMP NOT NULL,
    canal TEXT NOT NULL,
    estado TEXT NOT NULL
);

CREATE TABLE lineas_pedido (
    linea_id INTEGER PRIMARY KEY,
    pedido_id INTEGER NOT NULL REFERENCES pedidos (pedido_id),
    producto_id INTEGER NOT NULL REFERENCES productos (producto_id),
    unidades INTEGER NOT NULL CHECK (unidades > 0),
    precio NUMERIC(10, 2) NOT NULL CHECK (precio >= 0),
    descuento NUMERIC(5, 4) NOT NULL CHECK (descuento >= 0 AND descuento <= 1)
);

COPY productos (producto_id, producto, categoria, precio, coste)
FROM '/datos/productos.csv'
WITH (FORMAT csv, HEADER true);

COPY clientes (cliente_id, nombre, ciudad, fecha_alta, captacion)
FROM '/datos/clientes.csv'
WITH (FORMAT csv, HEADER true);

COPY pedidos (pedido_id, cliente_id, fecha, canal, estado)
FROM '/datos/pedidos.csv'
WITH (FORMAT csv, HEADER true);

COPY lineas_pedido (linea_id, pedido_id, producto_id, unidades, precio, descuento)
FROM '/datos/lineas_pedido.csv'
WITH (FORMAT csv, HEADER true);
