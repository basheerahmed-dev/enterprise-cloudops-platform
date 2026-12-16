
# Use a lightweight Python Linux image
FROM python:3.12-slim

# Set the working directory inside the container
WORKDIR /app

# Copy dependency definitions
COPY requirements.txt .

# Install application dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy application source code
COPY application/ ./application/

# Expose application port
EXPOSE 5000

# Start the application using Gunicorn
CMD ["gunicorn", "--bind", "0.0.0.0:5000", "application.app:app"]
