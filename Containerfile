ARG FREEBSD_RELEASE

FROM ghcr.io/appjail-makejails/core:${FREEBSD_RELEASE}

ARG NO_PKGCLEAN

LABEL org.opencontainers.image.title="Uptime Kuma" \
    org.opencontainers.image.description="Fancy self-hosted monitoring tool" \
    org.opencontainers.image.source="https://github.com/AppJail-makejails/uptime_kuma" \
    org.opencontainers.image.url="https://github.com/AppJail-makejails/uptime_kuma" \
    org.opencontainers.image.vendor="DtxdF" \
    org.opencontainers.image.authors="Jesús Daniel Colmenares Oviedo <dtxdf@disroot.org>"

RUN set -xe; \
    \
    pkg update; \
    pkg install -U uptime-kuma; \
    \
    if [ -z "${NO_PKGCLEAN}" ]; then \
        pkg clean -a; \
        rm -rf /var/cache/pkg/*; \
    fi; \
    rm -rf /var/db/pkg/repos/*

COPY entrypoint.sh /

RUN chmod +x /entrypoint.sh

WORKDIR /usr/local/www/uptime-kuma

VOLUME ["/var/db/uptime-kuma"]

EXPOSE 3001

ENTRYPOINT ["/entrypoint.sh"]
CMD ["uptime-kuma", "--host=0.0.0.0", "--port=3001", "--data-dir=/var/db/uptime-kuma"]

ENV UPTIME_KUMA_IS_CONTAINER=1
ENV PLAYWRIGHT_BROWSERS_PATH=/nonexistent
ENV UPTIME_KUMA_ERROR_LOG=/dev/stdout
