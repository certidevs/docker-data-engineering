from flask import Flask

app = Flask(__name__)


@app.get("/")
def portada():
    return {"tienda": "Brújula", "productos": 36}
