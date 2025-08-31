FROM python:3.10-alpine

# ENV PYTHONDONTWRITEBYTECODE=1 \
#     PYTHONUNBUFFERED=1

WORKDIR /app

# Copy and install deps first (better cache)
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Now copy your app code
COPY src/ ./src

# Use JSON-form CMD (prevents signal-handling issues)
CMD ["python", "src/app.py"]
# CMD ["gunicorn", "--bind", "0.0.0.0:5000", "app:app"]