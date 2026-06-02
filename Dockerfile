# 1. Pin to a specific SHA digest for immutability
FROM python:3.11-slim@sha256:1234567890abcdef1234567890abcdef

# 2. Set environment variables to secure Python execution
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

# 3. Create a non-root user and group
RUN addgroup --system appgroup && adduser --system --group appuser

# 4. Set the working directory
WORKDIR /app

# 5. Copy ONLY requirements first to leverage Docker cache
COPY requirements.txt .

# 6. Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# 7. Copy application code explicitly
COPY app.py .

# 8. Change ownership of the app directory to the non-root user
RUN chown -R appuser:appgroup /app

# 9. Switch to the non-root user before running the container
USER appuser

# 10. Run the application
CMD ["python", "app.py"]