# syntax=docker/dockerfile:1
FROM python:3.14-slim

WORKDIR /app
COPY app.py .

RUN useradd --create-home app
USER app

EXPOSE 8000
CMD ["python", "app.py"]
