FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1

RUN apt-get update && apt-get install -y --no-install-recommends \
    ffmpeg \
    git \
    libopus0 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY pyproject.toml README.md ./
COPY AloneMusic ./AloneMusic
COPY config.py app.py strings ./

RUN pip install --no-cache-dir --upgrade pip uv \
    && uv pip install --system .

CMD ["python", "-m", "AloneMusic"]
