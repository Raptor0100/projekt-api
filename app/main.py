import os
import socket
from fastapi import FastAPI

app = FastAPI(title="ATinS Microservice Demo")

@app.get("/")
def get_info():
    return {
        "status": "online",
        "hostname": socket.gethostname(),
        "environment": os.getenv("APP_ENV", "development"),
        "version": "1.0.0"
    }

@app.get("/healthz")
def healthcheck():
    return {"status": "healthy"}