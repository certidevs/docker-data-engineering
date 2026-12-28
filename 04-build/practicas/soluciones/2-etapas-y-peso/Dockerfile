FROM python:3.13-slim AS build
RUN apt-get update && apt-get install -y --no-install-recommends gcc \
    && rm -rf /var/lib/apt/lists/*
COPY requirements.txt /tmp/requirements.txt
RUN python -m pip install --no-cache-dir --target=/deps -r /tmp/requirements.txt

FROM gcr.io/distroless/python3-debian13:nonroot
COPY --from=build /deps /usr/local/lib/python3.13/dist-packages
COPY app.py /app/app.py
WORKDIR /app
USER nonroot
CMD ["/app/app.py"]
