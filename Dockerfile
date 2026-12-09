
FROM python:3.12-slim

WORKDIR /app

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Atualiza os pacotes do sistema com correções de segurança
RUN apt-get update && \
    apt-get install --only-upgrade -y --no-install-recommends \
        openssl \
        openssl-provider-legacy \
        ncurses-base \
        ncurses-bin \
        util-linux && \
    rm -rf /var/lib/apt/lists/*

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

COPY app.py .
COPY src/ ./src/
COPY templates/ ./templates/

EXPOSE 5000

CMD ["python", "app.py"]
