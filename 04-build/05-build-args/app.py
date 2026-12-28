import os

from flask import Flask, jsonify

app = Flask(__name__)


@app.get("/estado")
def estado():
    return jsonify(
        entorno=os.environ.get("APP_ENV"),
        token=os.environ.get("API_TOKEN"),
    )
