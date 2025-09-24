FROM python:3.9-slim

WORKDIR /app

# Install curl and flask
RUN apt-get update && apt-get install -y curl && pip install flask

COPY app.py .

CMD ["python", "app.py"]
