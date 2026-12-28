from evaluador import informe, revisar


def test_dockerfile_bueno_sin_observaciones() -> None:
    texto = 'FROM python:3.14-slim\nRUN useradd --create-home app\nUSER app\nCMD ["python", "app.py"]\n'
    assert revisar(texto) == []


def test_detecta_imagen_sin_etiqueta_y_sin_user() -> None:
    texto = 'FROM python\nCMD ["python", "app.py"]\n'
    assert revisar(texto) == ["línea 1: imagen base sin etiqueta", "sin línea USER: el contenedor correrá como root"]


def test_detecta_secreto_y_apt_get_sin_limpieza() -> None:
    texto = 'FROM python:3.14-slim\nRUN apt-get update\nENV CLAVE=sk-abcdef\nUSER app\n'
    assert revisar(texto) == [
        "línea 2: apt-get sin limpiar la caché",
        "línea 3: posible secreto en una capa",
    ]


def test_informe_sin_problemas() -> None:
    assert informe('FROM python:3.14-slim\nUSER app\n') == "El Dockerfile no muestra problemas obvios."
