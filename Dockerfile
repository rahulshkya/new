# new (Project Internshala) backend — FastAPI (backend/app/main.py) + MySQL. Port 8000.
# requirements.txt me mysql-connector-python aur PyJWT missing hain, isliye yahan alag se install kiye hain.
FROM python:3.12-slim
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1 PIP_NO_CACHE_DIR=1
WORKDIR /app
COPY backend/requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt mysql-connector-python PyJWT
COPY main.py ./
COPY backend/ ./backend/
COPY database/ ./database/
RUN useradd -m appuser && chown -R appuser /app
USER appuser
EXPOSE 8000
# Pehle tables banao (database/database_model.py), phir API chalao.
CMD ["sh", "-c", "python -m database.database_model; uvicorn main:app --host 0.0.0.0 --port 8000"]
