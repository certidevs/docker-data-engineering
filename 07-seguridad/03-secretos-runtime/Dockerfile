FROM python:3.14-slim
RUN useradd --system --uid 10001 --no-create-home app
RUN pip install --no-cache-dir "psycopg[binary]==3.2.13"
WORKDIR /app
COPY informe.py .
USER 10001
CMD ["python", "informe.py"]
