
FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
    bash \
    fortune-mod \
    fortunes-min \
    cowsay \
    netcat-openbsd \
    procps \
    && rm -rf /var/lib/apt/lists/*

RUN useradd --system --create-home --shell /usr/sbin/nologin appuser

WORKDIR /app

COPY wisecow.sh /app/wisecow.sh

RUN chmod +x /app/wisecow.sh && \
    chown -R appuser:appuser /app

ENV PATH="/usr/games:${PATH}"

EXPOSE 4499

USER appuser

STOPSIGNAL SIGTERM

CMD ["bash", "/app/wisecow.sh"]
