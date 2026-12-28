# syntax=docker/dockerfile:1
FROM debian:trixie-slim AS build
RUN apt-get update && apt-get install -y --no-install-recommends python3-venv
RUN python3 -m venv /venv
COPY requirements.txt .
RUN /venv/bin/pip install --no-cache-dir -r requirements.txt

FROM gcr.io/distroless/python3-debian13:nonroot
COPY --from=build /venv /venv
WORKDIR /app
COPY app.py .
EXPOSE 8000
ENTRYPOINT ["/venv/bin/python", "-m", "gunicorn"]
CMD ["--bind", "0.0.0.0:8000", "app:app"]
