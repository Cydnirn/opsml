FROM python:3.10-slim

WORKDIR /app

# Copy requirements first for better layer caching
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy the rest of the application
COPY . .

# Environment variables (consider using docker-compose or Kubernetes secrets for production)
ENV FLASK_APP=app.py
ENV FLASK_SECRET_KEY=lks
ENV PYTHONUNBUFFERED=1

# Expose the port the app runs on
EXPOSE 2000

# Command to run the application
CMD ["python", "app.py"]