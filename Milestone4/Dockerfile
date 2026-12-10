FROM python:3.10-slim

ARG INSTALL_ML=0

RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates libgomp1 && \
    rm -rf /var/lib/apt/lists/*

RUN groupadd -g 1000 appgroup && \
    useradd -u 1000 -g appgroup -m -s /bin/bash appuser

WORKDIR /app

COPY requirements.txt /app/requirements.txt
RUN pip install --no-cache-dir --default-timeout=300 --retries=10 -r /app/requirements.txt

RUN if [ "$INSTALL_ML" = "1" ]; then \
      pip install --no-cache-dir --default-timeout=600 --retries=10 --progress-bar off \
        "torch>=2.4.0,<2.7.0"; \
    fi

RUN if [ "$INSTALL_ML" = "1" ]; then \
      pip install --no-cache-dir --default-timeout=600 --retries=10 --progress-bar off \
        "transformers>=4.46.0,<4.51.0" \
        "accelerate>=1.0.0,<1.5.0" \
        "bitsandbytes>=0.44.0" \
        "sentence-transformers>=3.2.0,<4.0.0" \
        "sentencepiece>=0.2.0" \
        "protobuf>=4.25.0,<6.0.0" \
        "hf_transfer>=0.1.8"; \
    fi

COPY . /app

RUN chmod +x /app/entrypoint.sh && \
    mkdir -p /data /data/matplotlib /hf_cache /app/runtime_data && \
    chown -R appuser:appgroup /app /data /hf_cache

ENV APP_KIND=Franchise \
    AI_MODE=off \
    APP_DATA_DIR=/data \
    HF_HOME=/hf_cache \
    MPLCONFIGDIR=/data/matplotlib \
    TZ=Asia/Kolkata \
    PYTHONUNBUFFERED=1 \
    PORT=8000

USER appuser
EXPOSE 8000

HEALTHCHECK --interval=30s --timeout=10s --start-period=25s --retries=3 \
    CMD python -c "import urllib.request; urllib.request.urlopen('http://127.0.0.1:8000/api/health', timeout=5)" || exit 1

ENTRYPOINT ["/app/entrypoint.sh"]
