import os

from flask import Flask

app = Flask(__name__)


@app.get("/")
def inicio():
    return {"mensaje": "Inventario en marcha", "uid": os.getuid()}


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8000)
