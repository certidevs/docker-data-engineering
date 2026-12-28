FROM python:3.14-slim AS base
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .

FROM base AS test
RUN python -m unittest -v

FROM base
USER 10001
CMD ["gunicorn", "--no-control-socket", "--bind", "0.0.0.0:8000", "app:app"]
