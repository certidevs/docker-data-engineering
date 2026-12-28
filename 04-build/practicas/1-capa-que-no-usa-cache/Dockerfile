FROM python:3.14-slim

WORKDIR /app
COPY app.py requirements.txt ./
RUN python -m pip install --no-cache-dir -r requirements.txt
CMD ["python", "app.py"]
