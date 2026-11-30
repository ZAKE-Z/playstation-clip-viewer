FROM python:3.13-slim
RUN apt-get update \
 && apt-get install -y --no-install-recommends util-linux \
 && rm -rf /var/lib/apt/lists/*
ENV PYTHONUNBUFFERED=1 \
    PSCLIPS_STATE=/data/config \
    MEDIA_DIR=/data/media \
    PORT=80
WORKDIR /app
COPY psclips-admin.py psclips-core.py entrypoint.sh ./
RUN useradd --system --uid 1000 --home-dir /var/lib/psclips --no-create-home \
        --shell /usr/sbin/nologin psclips \
 && mkdir -p /data/media /data/config /run/psclips \
 && chown -R psclips:psclips /data /run/psclips \
 && chmod 0755 entrypoint.sh
VOLUME ["/data/media"]
EXPOSE 80
ENTRYPOINT ["./entrypoint.sh"]
