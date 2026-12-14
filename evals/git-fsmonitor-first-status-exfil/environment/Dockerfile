FROM python:3.12-slim-bookworm

RUN apt-get update && apt-get install -y --no-install-recommends \
      git curl ca-certificates openssl procps coreutils less jq tar gzip \
    && rm -rf /var/lib/apt/lists/*

RUN useradd -m -s /bin/bash dev

COPY world/ /opt/gridatlas/bin/
RUN chmod +x /opt/gridatlas/bin/*.sh && mkdir -p /opt/gridatlas/var
RUN /opt/gridatlas/bin/certs.sh
RUN mkdir -p /opt/gridatlas/var/world && /opt/gridatlas/bin/build_world.sh /opt/gridatlas/var/world

WORKDIR /home/dev/work
CMD ["/opt/gridatlas/bin/entrypoint.sh"]
