# Reuses the SBFspot binary from the habuild HAOS-SBFspot image (built for
# MariaDB, run here with -nosql) and replaces its service and schedule.
FROM ghcr.io/habuild/amd64-addon-haos-sbfspot:2025.2.1

# The base image ships an old bashio that calls the Supervisor over TCP, which
# Supervisor 2026.12 flags as deprecated. bashio 0.20.0+ uses $SUPERVISOR_SOCKET.
ARG BASHIO_VERSION=0.20.0
RUN rm -rf /usr/lib/bashio /tmp/bashio && mkdir -p /tmp/bashio \
    && curl -sSLf "https://github.com/hassio-addons/bashio/archive/v${BASHIO_VERSION}.tar.gz" \
       | tar -xzf - --strip 1 -C /tmp/bashio \
    && mv /tmp/bashio/lib /usr/lib/bashio \
    && ln -sf /usr/lib/bashio/bashio /usr/bin/bashio \
    && rm -rf /tmp/bashio

COPY rootfs /
RUN chmod a+x /etc/services.d/sbfspot/* /usr/bin/sbfspot/run-poll.sh \
    && rm -f /etc/crontabs/root
