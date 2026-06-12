FROM python:3.12-slim
WORKDIR /app
RUN apt-get update && apt-get install -y nmap curl sqlmap && rm -rf /var/lib/apt/lists/*
CMD ["sleep", "infinity"]
