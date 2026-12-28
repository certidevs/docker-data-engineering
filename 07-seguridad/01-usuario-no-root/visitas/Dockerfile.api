FROM python:3.14-slim
RUN useradd --system --uid 10001 --no-create-home --home-dir /srv/app app
RUN pip install --no-cache-dir gunicorn==27.0.1
WORKDIR /app
COPY api.py .
USER 10001
CMD ["gunicorn", "--bind", "0.0.0.0:8000", "api:app"]
