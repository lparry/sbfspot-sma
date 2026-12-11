# Reuses the SBFspot binary from the habuild HAOS-SBFspot image (built for
# MariaDB, run here with -nosql) and replaces its service and schedule.
FROM ghcr.io/habuild/amd64-addon-haos-sbfspot:2025.2.1

COPY rootfs /
RUN chmod a+x /etc/services.d/sbfspot/* /usr/bin/sbfspot/run-poll.sh \
    && rm -f /etc/crontabs/root
