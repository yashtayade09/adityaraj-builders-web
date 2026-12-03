#!/bin/sh
set -eu

echo "Running database migrations..."
python manage.py migrate --noinput

echo "Ensuring the owner account and initial content are present..."
python manage.py create_owner

echo "Collecting static files..."
python manage.py collectstatic --noinput || true

echo "Starting server with Gunicorn..."
exec gunicorn adityaraj_project.wsgi:application --bind 0.0.0.0:${PORT:-8000} --workers ${GUNICORN_WORKERS:-2}
