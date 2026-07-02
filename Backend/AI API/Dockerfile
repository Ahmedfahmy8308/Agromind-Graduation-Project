FROM python:3.11-slim

# Install system dependencies for OpenCV and compilation
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    libgl1 \
    libglib2.0-0 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Copy requirements and install Python dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy application source code
COPY . .

# Set default env values (overridden by compose/env file)
ENV PORT=5005
ENV HOST=0.0.0.0
ENV DEBUG=False

EXPOSE 5005

CMD ["python", "run.py"]
