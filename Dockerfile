FROM python:3.9-slim

WORKDIR /app

COPY app.py .

RUN pip install flask tzdata

EXPOSE 8080

CMD ["python", "app.py"]