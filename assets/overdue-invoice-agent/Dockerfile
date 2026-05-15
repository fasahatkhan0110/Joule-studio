FROM python:3.11-slim

WORKDIR /app

# Copy vendor wheels and requirements
COPY vendor/ ./vendor/
COPY requirements.txt .

# Install all dependencies, using vendor directory for offline wheels
RUN pip install --no-cache-dir \
        --find-links /app/vendor \
        -r requirements.txt

# Copy application code
COPY app/ ./app/

# Set environment variables
ENV PORT=5000
ENV HOST=0.0.0.0
ENV PYTHONPATH=/app

EXPOSE 5000

CMD ["python", "app/main.py", "--host", "0.0.0.0", "--port", "5000"]
