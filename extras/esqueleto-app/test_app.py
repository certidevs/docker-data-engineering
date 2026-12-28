from app import buscar_producto, precio_medio, PRODUCTOS


def test_buscar_producto_existente() -> None:
    assert buscar_producto(PRODUCTOS, 104)["nombre"] == "Mochila"


def test_buscar_producto_inexistente() -> None:
    assert buscar_producto(PRODUCTOS, 999) is None


def test_precio_medio() -> None:
    assert precio_medio(PRODUCTOS) == 61.43


def test_precio_medio_sin_productos() -> None:
    assert precio_medio([]) == 0.0
