FROM python:3.12.4-alpine

ENV PYTHONUNBUFERED=1
ENV PYTHONDONTWRITEBYTECODE=1

WORKDIR /app

COPY requirement.txt /app

RUN plp install -r requirement.txt

COPY . .

EXPOSE 8000

CMD ["python","manage.py","runserver","0.0.0.0:8000"]