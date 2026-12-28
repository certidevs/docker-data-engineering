import unittest

import app


class ResumenTest(unittest.TestCase):
    def test_cuenta_los_productos(self):
        self.assertTrue(app.resumen().startswith("2 productos"))


if __name__ == "__main__":
    unittest.main()
