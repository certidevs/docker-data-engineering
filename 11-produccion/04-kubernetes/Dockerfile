FROM python:3.14-slim
WORKDIR /app
RUN pip install --no-cache-dir redis
COPY app.py .
USER nobody
CMD ["python", "app.py"]
