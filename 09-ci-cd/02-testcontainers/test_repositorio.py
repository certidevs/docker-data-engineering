from decimal import Decimal

import psycopg
import pytest

import repositorio


def test_guardar_dos_veces_actualiza_el_precio(conexion):
    repositorio.guardar(conexion, "Botas Aneto", "129.90")
    repositorio.guardar(conexion, "Botas Aneto", "109.90")

    assert repositorio.listar(conexion) == [("Botas Aneto", Decimal("109.90"))]


def test_la_base_de_datos_rechaza_un_precio_negativo(conexion):
    with pytest.raises(psycopg.errors.CheckViolation):
        repositorio.guardar(conexion, "Forro polar Gredos", "-1")


def test_cada_prueba_empieza_sin_datos(conexion):
    assert repositorio.listar(conexion) == []
