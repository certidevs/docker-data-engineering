FROM python:3.14-slim
WORKDIR /app
COPY . .
RUN python -m py_compile app.py
USER nobody
CMD ["python", "app.py"]
