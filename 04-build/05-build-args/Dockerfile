ARG PYTHON_VERSION=3.14
FROM python:${PYTHON_VERSION}-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY app.py .

ARG APP_ENV=produccion
ARG API_TOKEN
ENV APP_ENV=${APP_ENV}
RUN echo "Imagen preparada para $APP_ENV"
CMD ["gunicorn", "--no-control-socket", "--bind", "0.0.0.0:8000", "app:app"]
