FROM python:3.13-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends libhidapi-hidraw0 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY . .
RUN pip install --no-cache-dir .

RUN useradd --create-home star61
USER star61

EXPOSE 8000
HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
    CMD ["python", "-c", "import urllib.request; urllib.request.urlopen('http://127.0.0.1:8000/api/health', timeout=3)"]

CMD ["star61", "--mock", "--host", "0.0.0.0", "--port", "8000"]
