from flask import Flask, jsonify

app = Flask(__name__)

productos = [
    {"id": 101, "nombre": "Botas Aneto", "precio": 129.9},
    {"id": 104, "nombre": "Zapatillas Ordesa", "precio": 109.0},
    {"id": 107, "nombre": "Chaqueta Posets", "precio": 179.0},
]


@app.get("/productos")
def listar_productos():
    return jsonify(productos)
