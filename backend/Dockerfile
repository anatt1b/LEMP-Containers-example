# syntax=docker/dockerfile:1

# Käytetään kevyttä Python 3.11 -imagea pohjana
FROM python:3.11-slim

# Estetään .pyc-tiedostojen luonti ja pakotetaan lokit tulostumaan heti
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1

# Asetetaan työhakemisto containerissa
WORKDIR /app

# Kopioidaan riippuvuuslista ja asennetaan ne
# (kopioidaan ensin vain requirements.txt jotta Docker voi käyttää välimuistia)
COPY backend/requirements.txt /app/requirements.txt
RUN pip install --no-cache-dir -r requirements.txt

# Kopioidaan muu backend-koodi
COPY backend/ /app/

# Backend kuuntelee porttia 8000
EXPOSE 8000

# Käynnistetään Gunicorn WSGI-serverinä kolmella worker-prosessilla
CMD ["gunicorn", "--workers", "3", "--bind", "0.0.0.0:8000", "app:app"]