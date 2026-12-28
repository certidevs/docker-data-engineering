FROM python:3.14-slim

ARG VERSION=1
ENV VERSION=$VERSION
WORKDIR /app
COPY app.py .
EXPOSE 8000
CMD ["python", "app.py"]
