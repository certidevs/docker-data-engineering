from flask import Flask

app = Flask(__name__)


@app.get("/tareas")
def tareas():
    return {"tareas": ["revisar el inventario"]}
