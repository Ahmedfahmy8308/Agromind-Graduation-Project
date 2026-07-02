FROM python:3.11-slim

WORKDIR /app

# Copy requirements and install dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy application source code
COPY . .

# Set default env values (overridden by compose/env file)
ENV PORT=5010
ENV HOST=0.0.0.0
ENV RELOAD=False
ENV DEBUG=False

EXPOSE 5010

CMD ["python", "run.py"]
