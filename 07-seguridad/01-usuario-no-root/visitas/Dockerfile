FROM python:3.14-slim
RUN useradd --system --uid 10001 --no-create-home app
WORKDIR /app
COPY app.py .
RUN mkdir datos && chown app:app datos
USER 10001
CMD ["python", "app.py"]
