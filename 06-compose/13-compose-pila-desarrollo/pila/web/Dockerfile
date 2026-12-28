FROM python:3.14-slim
ENV PYTHONUNBUFFERED=1
RUN useradd --create-home app
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir --root-user-action=ignore -r requirements.txt
COPY --chown=app:app app.py .
USER app
CMD ["python", "app.py"]
