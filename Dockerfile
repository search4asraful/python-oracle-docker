FROM python:3.11-slim

# Install dependencies (libaio required by Oracle client)
RUN apt-get update && apt-get install -y libaio-dev wget unzip && rm -rf /var/lib/apt/lists/*

RUN pip install oracledb flask

WORKDIR /app
RUN mkdir -p templates

COPY app.py .
COPY templates/ ./templates/

EXPOSE 5000

CMD ["python", "app.py"]