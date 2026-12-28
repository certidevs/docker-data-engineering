import psycopg
import pytest
from testcontainers.community.postgres import PostgresContainer

import repositorio


@pytest.fixture(scope="session")
def url_postgres():
    with PostgresContainer("postgres:18.7-alpine", driver=None) as postgres:
        yield postgres.get_connection_url()


@pytest.fixture
def conexion(url_postgres):
    with psycopg.connect(url_postgres) as conexion:
        repositorio.crear_esquema(conexion)
        yield conexion
        conexion.rollback()
