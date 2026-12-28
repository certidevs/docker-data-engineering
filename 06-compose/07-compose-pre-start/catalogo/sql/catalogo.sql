CREATE TABLE IF NOT EXISTS productos (
    producto_id integer PRIMARY KEY,
    producto text NOT NULL,
    precio numeric(10, 2) NOT NULL
);

INSERT INTO productos VALUES
    (101, 'Botas Aneto', 129.90),
    (201, 'Mochila Almanzor 60 L', 139.00),
    (301, 'Saco Monte Perdido', 114.00)
ON CONFLICT (producto_id) DO NOTHING;
