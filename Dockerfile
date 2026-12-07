FROM python:3.12-slim

# Prevent Python from writing .pyc files and buffer stdout/stderr
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

WORKDIR /app

# Install Django (no requirements.txt is present in the repo root)
RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir django

# Copy project files (manage.py, todoApp, todos, staticfiles, db.sqlite3)
COPY . .

# Apply database migrations
RUN python manage.py migrate

EXPOSE 8000

# Bind to 0.0.0.0 so the app is reachable outside the container
CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]
