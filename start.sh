#!/usr/bin/env bash
set -o errexit

python manage.py migrate --noinput
python manage.py collectstatic --noinput

# Carga automática de los 18 juegos oficiales de Pixel-Vault
python manage.py cargar_juegos


# Arrancar Gunicorn
gunicorn core.wsgi:application --bind 0.0.0.0:8000