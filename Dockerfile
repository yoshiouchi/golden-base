# Golden base image (simple, reproducible)
FROM --platform=linux/amd64 alpine:3.20

# Minimal baseline packages and non-root user
RUN apk add --no-cache ca-certificates tzdata && \
    addgroup -S app && adduser -S -G app app && \
    mkdir -p /app && chown -R app:app /app

# Helpful OCI labels for later identification in Sysdig
LABEL org.opencontainers.image.title="bullish-golden-base" \
      org.opencontainers.image.description="Bullish standard golden base (Alpine 3.20) used as the first layer for app images" \
      org.opencontainers.image.version="1.0.0" \
      org.opencontainers.image.vendor="Bullish" \
      com.bullish.golden="true" \
      com.bullish.golden.version="1.0.0"

USER app
WORKDIR /app

# Keep it generic; children will set ENTRYPOINT/CMD
CMD ["/bin/sh"]
