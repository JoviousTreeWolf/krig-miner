FROM ubuntu:24.04

ARG KRIG_VERSION

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        tar \
        libstdc++6 \
        libgcc-s1 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /opt/krig-miner

RUN set -eux; \
    curl -fL \
    "https://github.com/kryptex/krig-miner/releases/download/v${KRIG_VERSION}/krig-miner-${KRIG_VERSION}-linux-x64.tar.gz" \
    -o miner.tar.gz; \
    tar -xzf miner.tar.gz; \
    rm miner.tar.gz; \
    chmod +x krig-miner

COPY docker-entrypoint.sh /opt/krig-miner/docker-entrypoint.sh
RUN chmod +x /opt/krig-miner/docker-entrypoint.sh

ENTRYPOINT ["/opt/krig-miner/docker-entrypoint.sh"]
