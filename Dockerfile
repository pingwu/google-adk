FROM python:3.11-slim

# Set working directory
WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Copy requirements first (for better caching)
COPY requirements.txt .

# Install Python dependencies (including google-adk)
RUN pip install --no-cache-dir -r requirements.txt

# Set Python path
ENV PYTHONPATH=/app

# Expose ADK default port (internally runs on 8000)
EXPOSE 8000

# Application code will be mounted as volumes
# Run ADK web interface with proper host binding for Docker
CMD ["adk", "web", "--host", "0.0.0.0"]