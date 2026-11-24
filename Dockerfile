FROM python:3.14-slim

WORKDIR /app

COPY requirements.txt .
# pip danach entfernen: es wird zur Laufzeit nicht gebraucht und bringt eigene,
# vom Scanner gemeldete Bibliotheken mit (vendored urllib3, msgpack, setuptools).
RUN pip install --no-cache-dir -r requirements.txt \
    && pip uninstall -y pip

COPY app .

EXPOSE 8001
CMD ["uvicorn", "server:app", "--host", "0.0.0.0", "--port", "8001"]
