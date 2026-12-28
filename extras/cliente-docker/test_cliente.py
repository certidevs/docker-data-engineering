import subprocess
from pathlib import Path

import pytest

from cliente import ClienteDocker, ErrorDocker


def falso(codigos):
    """Un ejecutor falso que devuelve las respuestas dadas, en orden."""
    llamadas = []
    def ejecutar(orden):
        llamadas.append(orden)
        return subprocess.CompletedProcess(orden, codigos[len(llamadas) - 1], stderr="sin motor")
    return ejecutar, llamadas


def test_reintenta_y_devuelve_la_salida(tmp_path: Path) -> None:
    ejecutor, llamadas = falso([1, 0])
    docker = ClienteDocker(registro=str(tmp_path / "docker.log"), intentos=3, espera=0, ejecutor=ejecutor)
    docker.ejecutar(["ps"])
    assert len(llamadas) == 2


def test_devuelve_la_salida(tmp_path: Path) -> None:
    docker = ClienteDocker(registro=str(tmp_path / "docker.log"), espera=0,
                           ejecutor=lambda orden: subprocess.CompletedProcess(orden, 0, stdout="web\ndb\n"))
    assert docker.ejecutar(["ps"]) == "web\ndb\n"


def test_agota_los_reintentos(tmp_path: Path) -> None:
    docker = ClienteDocker(registro=str(tmp_path / "docker.log"), intentos=2, espera=0,
                           ejecutor=lambda orden: subprocess.CompletedProcess(orden, 1, stderr="sin motor"))
    with pytest.raises(ErrorDocker, match="tras 2 intentos"):
        docker.ejecutar(["ps"])


def test_registra_en_el_fichero(tmp_path: Path) -> None:
    ruta = tmp_path / "docker.log"
    docker = ClienteDocker(registro=str(ruta), espera=0,
                           ejecutor=lambda orden: subprocess.CompletedProcess(orden, 0, stdout=""))
    docker.ejecutar(["version"])
    assert "docker version" in ruta.read_text(encoding="utf-8")
