FROM python:3.11-slim

# Install dependencies (libaio required by Oracle client)
RUN apt-get update && apt-get install -y libaio-dev wget unzip && rm -rf /var/lib/apt/lists/*

# Install required Python packages
RUN pip install oracledb flask

# Create templates directory
WORKDIR /app
RUN mkdir -p templates

# Copy Flask app and templates
COPY app.py .
COPY templates/ ./templates/

# Expose Flask port
EXPOSE 5000

CMD ["python", "app.py"]