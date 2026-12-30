# cloudflared-riscv

Unofficial builds of [cloudflared](https://github.com/cloudflare/cloudflared) for RISC-V (riscv64) as a binary, plus a minimal multi-arch container image (amd64, arm64 and riscv64).

A GitHub Action runs on the 1st of every month, checks for a new cloudflared release, and if there is one builds it and publishes a release here plus a container image to GHCR. It can also be run manually from the Actions tab, with a `force` option to rebuild a version that is already released.

## Binary

Download `cloudflared-linux-riscv64` from the [latest release](https://github.com/ForkPrince/cloudflared-riscv/releases/latest):

```sh
curl -LO https://github.com/ForkPrince/cloudflared-riscv/releases/latest/download/cloudflared-linux-riscv64
chmod +x cloudflared-linux-riscv64
./cloudflared-linux-riscv64 --version
```

Autoupdate is disabled in these builds, since upstream does not publish a riscv64 binary to update to. Update by downloading a newer release.

## Container

```sh
docker pull ghcr.io/forkprince/cloudflared-riscv:latest
docker run --rm ghcr.io/forkprince/cloudflared-riscv:latest --version
```

The image is multi-arch (amd64, arm64 and riscv64): the upstream distroless base with the matching binary, running as the `nonroot` user with `NO_AUTOUPDATE=true`, same as the official image. A specific version can be pulled by tag, e.g. `ghcr.io/forkprince/cloudflared-riscv:2026.12.2`.

The `Dockerfile` copies in a prebuilt `cloudflared-container-<arch>` binary produced by the workflow, so it is not meant to be built standalone from a fresh clone.

## Patches

Any `*.patch` files in `patches/` are applied to the cloudflared source, in filename order, before building. None are currently needed. Upstream's own Go patches in `.ci/patches/` are also applied to the Go toolchain when they match the Go version in use, same as the official builds.
