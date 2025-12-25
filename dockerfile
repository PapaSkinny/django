# Dockerfile
FROM python:3.11-slim

WORKDIR /app

# Установим системные зависимости (если нужны)
RUN apt-get update && apt-get install -y --no-install-recommends \
    gcc \
    && rm -rf /var/lib/apt/lists/*

# Установим зависимости Python
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Скопируем код
COPY . .

# Соберём статику
RUN python manage.py collectstatic --noinput

# Запустим Gunicorn
CMD ["gunicorn", "--bind", "0.0.0.0:8000", "--timeout", "120", "holiday_menu.wsgi:application"]