FROM python:3.14-slim

ARG CLAVE
RUN echo "$CLAVE" > /clave.txt
WORKDIR /app
COPY app.py .
CMD ["python", "app.py"]
