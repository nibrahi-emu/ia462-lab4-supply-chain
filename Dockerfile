
# IA 462 Lab 4 - digest-pinned base image
FROM python:3.15-slim@sha256:08a4c22c92b79ec821a7ad49768480039ee5b7accac3955228e75366e30abc8e

LABEL maintainer="student@emich.edu"
LABEL description="IA 462 Lab 4 - Supply-Chain-Hardened App"

# Remediate vulnerable Debian package
RUN apt-get update && \
    apt-get install -y --no-install-recommends --only-upgrade libzstd1 && \
    rm -rf /var/lib/apt/lists/*

RUN groupadd --system appgroup && \
    useradd --system --gid appgroup --home /app --shell /usr/sbin/nologin appuser

WORKDIR /app

COPY --chown=appuser:appgroup requirements.lock ./requirements.txt

RUN pip install --no-cache-dir --require-hashes -r requirements.txt && \
    pip uninstall -y setuptools wheel

COPY --chown=appuser:appgroup app/ ./app/

USER appuser
EXPOSE 5000
CMD ["python3", "app/app.py"]
