from flask import Flask, jsonify

app = Flask(__name__)


@app.get("/productos")
def listar_productos():
    return jsonify([{"id": 101, "nombre": "Botas Aneto", "precio": 129.9}])
