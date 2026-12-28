FROM python:3.14-slim

RUN groupadd --system aplicacion && useradd --system --gid aplicacion --home-dir /app aplicacion
WORKDIR /app
COPY app.py .
EXPOSE 8000
USER aplicacion
CMD ["python", "app.py"]
