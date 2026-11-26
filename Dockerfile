FROM python:3.9-slim

WORKDIR /app
# Install MySQL client dependencies
RUN apt-get update && apt-get install -y \
    default-libmysqlclient-dev \
    gcc \
    && rm -rf /var/lib/apt/lists/*

# Copy requirements first so Docker can cache the pip install layer
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy the application code from the app/ folder into /app
COPY app/ .

# Default database settings. Override them with docker compose or docker run -e.
ENV MYSQL_HOST=mysql
ENV MYSQL_PORT=3306
ENV MYSQL_USER=root
ENV MYSQL_DATABASE=devops
# MYSQL_PASSWORD is NOT set here. It comes from .env at runtime, so it never gets committed.

EXPOSE 5000

CMD ["python", "main.py"]