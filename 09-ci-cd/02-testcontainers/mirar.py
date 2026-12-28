import subprocess

from testcontainers.community.postgres import PostgresContainer

with PostgresContainer("postgres:18.7-alpine", driver=None) as postgres:
    print(postgres.get_connection_url(), flush=True)
    subprocess.run(["docker", "ps", "--format", "table {{.Image}}\t{{.Status}}\t{{.Ports}}"])
