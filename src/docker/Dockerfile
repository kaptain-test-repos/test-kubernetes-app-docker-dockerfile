FROM debian:bullseye-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
    vim \
    && rm -rf /var/lib/apt/lists/*

CMD ["vim", "--version"]
