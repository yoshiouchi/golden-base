# Golden base v1.0.1 (Debian) — intentionally different from Alpine
FROM --platform=linux/amd64 debian:bookworm-slim

ARG DEBIAN_FRONTEND=noninteractive

# Minimal baseline + non-root user
RUN apt-get update \
 && apt-get install -y --no-install-recommends ca-certificates tzdata \
 && rm -rf /var/lib/apt/lists/* \
 && groupadd -r app && useradd -r -g app app \
 && mkdir -p /app && chown -R app:app /app

# Unique marker so ancestry is unmistakable
RUN echo "Bullish Golden Base v1.0.1 — marker file" > /golden-base.txt \
 && chown app:app /golden-base.txt

# Helpful labels (updated version)
LABEL org.opencontainers.image.title="bullish-golden-base" \
      org.opencontainers.image.description="Bullish standard golden base (Debian) used as the first layer for app images" \
      org.opencontainers.image.version="1.0.1" \
      org.opencontainers.image.vendor="Bullish" \
      com.bullish.golden="true" \
      com.bullish.golden.version="1.0.1"

USER app
WORKDIR /app
CMD ["/bin/sh"]

