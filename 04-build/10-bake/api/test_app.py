import unittest

from app import app


class TestProductos(unittest.TestCase):
    def test_lista_productos(self):
        respuesta = app.test_client().get("/productos")
        self.assertEqual(respuesta.status_code, 200)
        self.assertEqual(respuesta.json[0]["id"], 101)
