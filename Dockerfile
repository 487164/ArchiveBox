# Imagen oficial (no la rama :dev de este fork)
FROM archivebox/archivebox:latest

# Ajustes para CI (sin sandbox de Chrome ni servicios externos)
ENV DATA_DIR=/data \
    CHROME_SANDBOX=False \
    SAVE_ARCHIVE_DOT_ORG=False \
    TIMEOUT=90 \
    MEDIA_MAX_SIZE=100m \
    SAVE_MEDIA=False \
    PUBLIC_INDEX=True \
    PUBLIC_SNAPSHOTS=True

COPY ci-entrypoint.sh /usr/local/bin/ci-entrypoint.sh
RUN chmod +x /usr/local/bin/ci-entrypoint.sh

WORKDIR /data
VOLUME /data

CMD ["ci-entrypoint.sh"]
