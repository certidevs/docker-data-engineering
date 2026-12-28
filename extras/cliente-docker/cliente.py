"""Cliente de Docker por subprocess, con reintentos y registro.

Llama al motor de Docker sin depender de ningún paquete: ejecuta `docker`
con subprocess y, si el motor tarda en arrancar o falla un intento, reintenta
con una espera que crece. Todo queda registrado en el fichero de registro.

Uso:

    from cliente import ClienteDocker

    docker = ClienteDocker(registro="docker.log")
    print(docker.ejecutar(["ps", "--format", "{{.Names}}"]))
"""

import logging
import subprocess
import time
from collections.abc import Callable


class ErrorDocker(RuntimeError):
    """El motor devolvió un error tras agotar los reintentos."""


class ClienteDocker:
    """Ejecuta órdenes de `docker` con reintentos y registro."""

    def __init__(self, registro: str = "docker.log", intentos: int = 3,
                 espera: float = 1.0, ejecutor: Callable | None = None) -> None:
        self.intentos = intentos
        self.espera = espera
        self.ejecutor = ejecutor or self._subprocess
        self.registro = logging.getLogger("cliente-docker")
        manejador = logging.FileHandler(registro, encoding="utf-8")
        manejador.setFormatter(logging.Formatter("%(asctime)s %(levelname)s %(message)s"))
        self.registro.addHandler(manejador)
        self.registro.setLevel(logging.INFO)

    @staticmethod
    def _subprocess(orden: list[str]) -> subprocess.CompletedProcess:
        return subprocess.run(["docker", *orden], capture_output=True, text=True)

    def ejecutar(self, orden: list[str]) -> str:
        """Ejecuta la orden y devuelve su salida. Reintenta hasta `intentos` veces."""
        for intento in range(1, self.intentos + 1):
            resultado = self.ejecutor(orden)
            if resultado.returncode == 0:
                self.registro.info("docker %s -> ok", " ".join(orden))
                return resultado.stdout
            self.registro.warning("docker %s -> intento %d falló: %s",
                                  " ".join(orden), intento, resultado.stderr.strip())
            if intento < self.intentos:
                time.sleep(self.espera * intento)
        raise ErrorDocker(f"docker {' '.join(orden)} falló tras {self.intentos} intentos")
