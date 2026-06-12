FROM ubuntu:24.04
RUN useradd -m -s /bin/bash pentester
RUN echo "FLAG{ravenx_privesc_complete}" > /root/flag.txt && chmod 600 /root/flag.txt
RUN apt-get update && apt-get install -y sudo curl python3 && rm -rf /var/lib/apt/lists/*
CMD ["sleep", "infinity"]
