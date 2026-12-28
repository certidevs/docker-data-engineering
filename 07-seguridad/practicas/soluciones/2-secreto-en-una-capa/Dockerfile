FROM python:3.14-slim

RUN --mount=type=secret,id=clave sh -c 'test -s /run/secrets/clave && echo "clave recibida en el build" > /app-clave.txt'
WORKDIR /app
COPY app.py .
CMD ["python", "app.py"]
