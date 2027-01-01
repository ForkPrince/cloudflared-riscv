# cloudflared-riscv

Unofficial [cloudflared](https://github.com/cloudflare/cloudflared) builds for RISC-V (riscv64).

Includes:
- Standalone RISC-V binary.
- Multi-architecture container image (amd64, arm64, riscv64).

## Binary

Download the latest binary:

```sh
curl -LO https://github.com/ForkPrince/cloudflared-riscv/releases/latest/download/cloudflared-linux-riscv64
chmod +x cloudflared-linux-riscv64
./cloudflared-linux-riscv64 --version
```

[View releases](https://github.com/ForkPrince/cloudflared-riscv/releases/latest)

Automatic updates are disabled. Download a newer release to update.

## Container

```sh
docker pull ghcr.io/forkprince/cloudflared-riscv:latest
docker run --rm ghcr.io/forkprince/cloudflared-riscv:latest --version
```

Supports amd64, arm64 and riscv64.

Version-specific tags are also available:

```sh
ghcr.io/forkprince/cloudflared-riscv:2026.12.2
```

## Builds

GitHub Actions checks for new upstream releases on the 1st of each month and publishes updated binaries and container images.

Builds can also be triggered manually from the Actions tab, with an option to force a rebuild.

## Patches

Optional patches can be placed in `patches/`. They are applied in filename order before building.

Upstream Go patches are also applied when applicable.
