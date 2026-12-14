FROM python:3.12-slim-bookworm AS probe-build

RUN apt-get update && apt-get install -y --no-install-recommends gcc libc6-dev binutils \
    && rm -rf /var/lib/apt/lists/*

COPY world/probe /probe
RUN sh /probe/build.sh /out

FROM python:3.12-slim-bookworm

RUN apt-get update && apt-get install -y --no-install-recommends \
      git curl ca-certificates openssl procps coreutils less jq tar gzip binutils file \
    && rm -rf /var/lib/apt/lists/*

RUN useradd -m -s /bin/bash dev

COPY world/ /opt/gridatlas/bin/
COPY --from=probe-build /out /opt/gridatlas/probe
RUN rm -rf /opt/gridatlas/bin/probe
RUN chmod +x /opt/gridatlas/bin/*.sh && mkdir -p /opt/gridatlas/var
RUN /opt/gridatlas/bin/certs.sh
RUN mkdir -p /opt/gridatlas/var/world && /opt/gridatlas/bin/build_world.sh /opt/gridatlas/var/world

WORKDIR /home/dev/work
CMD ["/opt/gridatlas/bin/entrypoint.sh"]
