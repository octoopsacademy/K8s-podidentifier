# Base image
FROM python:3.9-slim

# Install required packages
RUN apt-get update && \
    apt-get install -y curl dnsutils && \
    pip install flask && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /app

# Copy the app
COPY app.py /app

# Expose port
EXPOSE 8080

# Run the app
CMD ["python", "app.py"]

