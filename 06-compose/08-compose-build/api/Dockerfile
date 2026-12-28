FROM python:3.14-slim AS base
ARG ENTORNO=produccion
ENV ENTORNO=$ENTORNO PYTHONUNBUFFERED=1
WORKDIR /app
COPY app.py .

FROM base AS pruebas
RUN python -m py_compile app.py

FROM base AS final
RUN useradd --create-home app
USER app
EXPOSE 8000
CMD ["python", "app.py"]
