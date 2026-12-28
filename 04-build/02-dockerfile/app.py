from flask import Flask, jsonify

app = Flask(__name__)
TAREAS = [{"id": 1, "titulo": "Preparar el pedido 56128", "hecha": True},
          {"id": 2, "titulo": "Reponer Botas Aneto", "hecha": False}]


@app.get("/tareas")
def listar():
    return jsonify(TAREAS)


@app.get("/salud")
def salud():
    return {"estado": "ok"}
