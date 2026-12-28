# syntax=docker/dockerfile:1
FROM python:3.14-slim
ARG BUILD_TOKEN
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY app.py .
USER 10001
CMD ["gunicorn", "--no-control-socket", "--bind", "0.0.0.0:8000", "app:app"]
