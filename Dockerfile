FROM python:3.13-slim

WORKDIR /app

# System deps (psycopg2)
RUN apt-get update && apt-get install -y \
    build-essential \
    libpq-dev \
    && rm -rf /var/lib/apt/lists/*

RUN pip install --upgrade \
    pip \
    pipenv

ENV PYTHONPATH=/app/src

CMD ["python", "-m", "project.main"]
