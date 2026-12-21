# Official Playwright image: Python, Chromium and its system libraries preinstalled.
FROM mcr.microsoft.com/playwright/python:v1.63.0-noble

WORKDIR /app
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    HEADLESS=true

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

# One process: the API plus the in-process worker that drives Weave.
CMD ["python", "app.py"]
