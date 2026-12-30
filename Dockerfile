FROM gcr.io/distroless/base-debian13:nonroot

LABEL org.opencontainers.image.source="https://github.com/ForkPrince/cloudflared-riscv"

ARG TARGETARCH
COPY --chown=65532:65532 cloudflared-container-${TARGETARCH} /usr/local/bin/cloudflared

USER 65532:65532

ENV NO_AUTOUPDATE=true

ENTRYPOINT ["cloudflared"]
CMD ["version"]
