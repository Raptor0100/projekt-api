FROM python:3.12-slim

WORKDIR /app

# Najpierw same zależności (wykorzystanie cache!)
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Dopiero potem kod aplikacji
COPY app/ ./app/

# Zmienne środowiskowe
ENV PYTHONUNBUFFERED=1 \
    APP_ENV=production

# Dobre praktyki: non-root user
RUN useradd -u 10001 -m appuser && \
    chown -R appuser:appuser /app
USER appuser

EXPOSE 8000

CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]