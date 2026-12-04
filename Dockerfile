# Docker-Adventskalender: one image per year, tagged with the year.
# The content of a year lives in years/<YEAR>/ (entrypoint.sh plus text
# files); the workflow builds every year with --build-arg YEAR=<YEAR>.

FROM alpine:3.25.0@sha256:69447917796609cfd4bc55d0e4989e311549510ca3c5ee4eb768e25dce5f78bc

ARG YEAR

LABEL org.opencontainers.image.title="adventskalender"
LABEL org.opencontainers.image.description="Docker-Adventskalender ${YEAR}: one door per day from 1 to 24 December"
LABEL org.opencontainers.image.vendor="tuxpeople"
LABEL org.opencontainers.image.source="https://github.com/tuxpeople/docker-adventskalender"
LABEL org.opencontainers.image.licenses="MIT"

# bash for the scripts, ncurses for tput (colours and boxes)
# hadolint ignore=DL3018
RUN apk upgrade --no-cache && \
    apk add --no-cache bash ncurses

WORKDIR /app
COPY --chmod=644 years/${YEAR}/ /app/
RUN chmod 755 /app/entrypoint.sh

ENV TERM=xterm-256color
USER 1000

ENTRYPOINT ["bash", "/app/entrypoint.sh"]
