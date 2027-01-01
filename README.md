# rathole for Debian 13 (trixie-slim)

[![Daily CI](https://github.com/dgcosenza/rathole-docker/actions/workflows/daily.yml/badge.svg)](https://github.com/dgcosenza/rathole-docker/actions/workflows/daily.yml)
[![OpenSSF Scorecard Workflow](https://github.com/dgcosenza/rathole-docker/actions/workflows/scorecard.yml/badge.svg)](https://github.com/dgcosenza/rathole-docker/actions/workflows/scorecard.yml)
[![Gitleaks Secret Scan](https://github.com/dgcosenza/rathole-docker/actions/workflows/gitleaks.yml/badge.svg)](https://github.com/dgcosenza/rathole-docker/actions/workflows/gitleaks.yml)
[![Public Content Check](https://github.com/dgcosenza/rathole-docker/actions/workflows/public-check.yml/badge.svg)](https://github.com/dgcosenza/rathole-docker/actions/workflows/public-check.yml)
[![Static Security](https://github.com/dgcosenza/rathole-docker/actions/workflows/static-security.yml/badge.svg)](https://github.com/dgcosenza/rathole-docker/actions/workflows/static-security.yml)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/dgcosenza/rathole-docker/badge)](https://scorecard.dev/viewer/?uri=github.com/dgcosenza/rathole-docker)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/18814/badge)](https://www.bestpractices.dev/projects/18814)

[![Trivy + Grype CVEs](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Frathole%2Fcves.json&logo=trivy&logoColor=white)](https://github.com/dgcosenza/rathole-docker/security/code-scanning)
[![Supply Chain: Cosign + SLSA L3 + SBOM](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Frathole%2Fsupply-chain.json)](https://github.com/dgcosenza/rathole-docker/attestations)
[![Rootless Runtime](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Frathole%2Frootless.json&logo=linux&logoColor=white)](https://github.com/dgcosenza/rathole-docker/blob/main/Dockerfile)
[![SBOM: SPDX + CycloneDX](https://img.shields.io/badge/SBOM-SPDX%20%2B%20CycloneDX-0A7BBB?logo=spdx&logoColor=white)](https://github.com/dgcosenza/rathole-docker/releases/latest)
[![Base OS](https://img.shields.io/badge/base-Debian%2013%20(trixie--slim)-A81D33?logo=debian&logoColor=white)](https://github.com/dgcosenza/rathole-docker/blob/main/Dockerfile)
[![Architectures](https://img.shields.io/badge/arch-amd64%20%7C%20arm64-007ec6?logo=linux&logoColor=white)](https://github.com/dgcosenza/rathole-docker#supported-architectures)
[![Healthcheck: CI Verified](https://img.shields.io/badge/healthcheck-CI%20verified-brightgreen?logo=docker&logoColor=white)](https://github.com/dgcosenza/rathole-docker#healthcheck)
[![Renovate Enabled](https://img.shields.io/badge/renovate-enabled-1A1F6C?logo=renovate&logoColor=white)](https://github.com/dgcosenza/rathole-docker/blob/main/renovate.json)
[![Dependabot Enabled](https://img.shields.io/badge/dependabot-enabled-025E8C?logo=dependabot&logoColor=white)](https://github.com/dgcosenza/rathole-docker/blob/main/.github/dependabot.yml)
[![Daily Rebuilds](https://img.shields.io/badge/rebuilds-daily-2088FF?logo=githubactions&logoColor=white)](https://github.com/dgcosenza/rathole-docker/actions/workflows/daily.yml)

[![Latest Release](https://img.shields.io/github/v/release/dgcosenza/rathole-docker?label=version&logo=github)](https://github.com/dgcosenza/rathole-docker/releases/latest)
[![Release Date](https://img.shields.io/github/release-date/dgcosenza/rathole-docker?label=released&logo=github)](https://github.com/dgcosenza/rathole-docker/releases/latest)
[![Last Commit](https://img.shields.io/github/last-commit/dgcosenza/rathole-docker?logo=github)](https://github.com/dgcosenza/rathole-docker/commits/main)
[![Docker Pulls](https://img.shields.io/docker/pulls/dgcosenza/rathole?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/rathole)
[![Docker Image Size](https://img.shields.io/docker/image-size/dgcosenza/rathole/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/rathole)
[![Registries: Docker Hub + GHCR + GitLab](https://img.shields.io/badge/registries-Docker%20Hub%20%2B%20GHCR%20%2B%20GitLab-2496ED?logo=docker&logoColor=white)](https://github.com/dgcosenza/rathole-docker/pkgs/container/rathole)
[![Packaging License: MIT](https://img.shields.io/badge/packaging-MIT-blue?logo=opensourceinitiative&logoColor=white)](https://github.com/dgcosenza/rathole-docker/blob/main/LICENSE)
[![Upstream License: Apache-2.0](https://img.shields.io/badge/upstream-Apache--2.0-green?logo=opensourceinitiative&logoColor=white)](https://github.com/rathole-org/rathole/blob/main/LICENSE)
[![GitHub Issues](https://img.shields.io/github/issues/dgcosenza/rathole-docker?logo=github)](https://github.com/dgcosenza/rathole-docker/issues)
[![FNX Labs Catalog](https://img.shields.io/badge/catalog-FNX%20Labs-0b1020?logo=githubpages&logoColor=white)](https://dgcosenza.github.io/)
[![Retention Policy](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcatalog%2Fretention.json)](https://dgcosenza.github.io/#retention-policy)

> **What it is for (Web & Reverse Proxy):** Ultra-lightweight Rust NAT traversal reverse proxy for exposing services behind firewalls with low memory footprint, encrypted Noise/TLS tunnels, and hot config reload.

A hardened, source-built, multi-arch, rootless **Debian 13 (`trixie-slim`)** container image of [rathole](https://github.com/rathole-org/rathole) for lightweight, high-performance reverse proxy tunneling and secure NAT traversal. Compiled natively from official Rust source with updated dependencies, full TLS, Noise protocol, WebSocket, and hot-reload support, then copied into a minimal flattened runtime stage. Maintained by **Daniel G. Cosenza from FNX Labs**.

- **Docker Hub:** [`dgcosenza/rathole`](https://hub.docker.com/r/dgcosenza/rathole)
- **GitHub Container Registry (GHCR):** [`ghcr.io/dgcosenza/rathole`](https://github.com/dgcosenza/rathole-docker/pkgs/container/rathole) (identical signed multi-arch digest)
- **GitLab Container Registry:** [`registry.gitlab.com/dgcosenza/containers/rathole`](https://gitlab.com/dgcosenza/containers/container_registry) (identical signed digest)
- **Source Repository:** [`dgcosenza/rathole-docker`](https://github.com/dgcosenza/rathole-docker)
- **Upstream Application:** [`rathole-org/rathole`](https://github.com/rathole-org/rathole) (`Apache-2.0`)

---

## Overview

`dgcosenza/rathole` builds official releases of `rathole` from Rust source on `linux/amd64` and `linux/arm64` with full server and client capabilities (`server`, `client`, `tls`, `noise`, `websocket`, `hot-reload`):

- **Secure transports:** Supports Noise Protocol (`Noise_NK_25519_ChaChaPoly_BLAKE2s` with built-in `--genkey` X25519 key generation), TLS via Debian system OpenSSL 3 (`libssl3t64`), and WebSockets over TLS.
- **Rootless & read-only rootfs ready:** Runs strictly as `USER 10001:10001` (`rathole`) with `WORKDIR /etc/rathole`, verified with `--network none --read-only --cap-drop ALL --security-opt no-new-privileges:true`.
- **Lean flattened runtime:** Compilers, Cargo caches, and build headers are excluded from the final image; the runtime keeps only `ca-certificates`, `libssl3t64`, `tzdata`, upstream license notices, and the stripped `/usr/local/bin/rathole` binary.
- **Hardened supply chain:** Zero fixable CVEs (Trivy + Grype on SPDX SBOM), Dive `>= 95%`, Cosign OIDC signatures, SPDX + CycloneDX SBOMs, and SLSA Build L3 provenance.

---

## Current Versions

<!-- versions:start -->
| Component | Resolved Version |
| --- | --- |
| rathole | `0.5.0` |
| Rust | `1.101.0` |
| Base OS | `Debian 13.8 (trixie-slim)` |
| Architectures | `linux/amd64, linux/arm64` |
| Compressed size (per arch) | `amd64: 33.2 MB, arm64: 33.7 MB` |
| Last verified build (UTC) | `2027-01-01` |
| Published multi-arch digest | `dgcosenza/rathole@sha256:4cba79cc871f93e1fe90c79cbdac25b0d68abf11c0c7b9266258c3b447e2a669` |
| GHCR mirror | `ghcr.io/dgcosenza/rathole@sha256:4cba79cc871f93e1fe90c79cbdac25b0d68abf11c0c7b9266258c3b447e2a669` |
| GitLab mirror | `registry.gitlab.com/dgcosenza/containers/rathole@sha256:4cba79cc871f93e1fe90c79cbdac25b0d68abf11c0c7b9266258c3b447e2a669` |
| Supply chain | Cosign OIDC signed + SPDX & CycloneDX SBOM attestations + SLSA Build L3 provenance |
| Security gate (Trivy + Grype on SBOM) | **0 fixable findings of any severity** (17 upstream-unfixed) |

Currently tracked upstream-unfixed findings (no fix released): `CVE-2025-69720`, `CVE-2026-119373`, `CVE-2026-119374`, `CVE-2026-119379`, `CVE-2026-119586`, `CVE-2026-146838`, `CVE-2026-154739`, `CVE-2026-154740`, `CVE-2026-159452`, `CVE-2026-16742` (+7 more in CI artifacts).
<!-- versions:end -->

---

## Supported Tags & Tag Policy

Identical OCI digests are published to **Docker Hub** (`dgcosenza/rathole`), **GHCR** (`ghcr.io/dgcosenza/rathole`), and **GitLab Container Registry** (`registry.gitlab.com/dgcosenza/containers/rathole`), accompanied by an automated signed [GitHub Release](https://github.com/dgcosenza/rathole-docker/releases):

| Tag | Policy | Description |
| --- | --- | --- |
| `<version>-<YYYYMMDD>` (e.g. `0.5.0-20261226`) | **Immutable** | Date-stamped daily rebuild. |
| `sha-<short>` | **Immutable** | Packaging Git commit tag. |
| `<version>` (e.g. `0.5.0`) | Moving | Latest Debian 13 rebuild of that rathole release. |
| `latest` | Moving | Latest verified rathole build. |

**Retention policy:** Floating tags (`latest`) and GitHub Releases are kept indefinitely; current + 2 prior upstream versions are protected; daily `*-YYYYMMDD` snapshots are retained for **30 days** (min 14) and `sha-*` tags for **14 days** (min 7), pruned weekly on Sundays - see the [FNX Labs Retention & Cleanup Policy](https://dgcosenza.github.io/#retention-policy).

**Production pinning:** Pin by immutable digest:

```yaml
image: dgcosenza/rathole:0.5.0@sha256:<digest>
# or via GitHub Container Registry (identical digest):
image: ghcr.io/dgcosenza/rathole:0.5.0@sha256:<digest>
# or via GitLab Container Registry (identical digest):
image: registry.gitlab.com/dgcosenza/containers/rathole:0.5.0@sha256:<digest>
```

---

## Supported Architectures

| Architecture | Status | Verification |
| --- | --- | --- |
| `linux/amd64` | **Published & natively tested** | Smoke-tested (UID/GID `10001`, `rathole --version`, `rathole --genkey`, live `rathole --server` startup, and `HEALTHCHECK` under `--network none --read-only --cap-drop ALL`), Dive-gated, and scanned on x86_64 runners. |
| `linux/arm64` | **Published & natively tested** | Smoke-tested (UID/GID `10001`, `rathole --version`, `rathole --genkey`, live `rathole --server` startup, and `HEALTHCHECK` under `--network none --read-only --cap-drop ALL`), Dive-gated, and scanned on ARM64 runners. |

---

## Quick Start

### Generate a Noise Protocol X25519 Keypair

```bash
docker run --rm \
  --network none \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  dgcosenza/rathole:latest --genkey
```

### Run as Server

Create `server.toml` (readable by UID/GID `10001`, for example mode `0644` or owned by `10001:10001`):

```toml
[server]
bind_addr = "0.0.0.0:2333"
default_token = "replace-with-strong-secret-token"

[server.transport]
type = "noise"

[server.transport.noise]
local_private_key = "<paste-private-key-from-genkey>"

[server.services.web]
bind_addr = "0.0.0.0:8080"
```

Start the hardened server container:

```bash
docker run -d --name rathole-server \
  --restart unless-stopped \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /tmp:noexec,nosuid,size=16m \
  -v "$PWD/server.toml:/etc/rathole/server.toml:ro" \
  -p 2333:2333 \
  -p 8080:8080 \
  dgcosenza/rathole:latest --server /etc/rathole/server.toml
```

### Run as Client

Create `client.toml`:

```toml
[client]
remote_addr = "tunnel.example.invalid:2333"
default_token = "replace-with-strong-secret-token"

[client.transport]
type = "noise"

[client.transport.noise]
remote_public_key = "<paste-public-key-from-genkey>"

[client.services.web]
local_addr = "127.0.0.1:80"
```

Start the hardened client container:

```bash
docker run -d --name rathole-client \
  --restart unless-stopped \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /tmp:noexec,nosuid,size=16m \
  -v "$PWD/client.toml:/etc/rathole/client.toml:ro" \
  dgcosenza/rathole:latest --client /etc/rathole/client.toml
```

### Hardened Docker Compose

See [`docker-compose.example.yml`](https://github.com/dgcosenza/rathole-docker/blob/main/docker-compose.example.yml) for hardened `server` and `client` Compose profiles:

```bash
docker compose -f docker-compose.example.yml --profile server up -d
docker compose -f docker-compose.example.yml --profile client up -d
```

---

## Configuration

### Paths, Ports & Environment

| Resource | Default | Purpose |
| --- | --- | --- |
| `/etc/rathole` | `WORKDIR` & `VOLUME`, owner `rathole:rathole` (`10001:10001`) | Mount point for `server.toml` or `client.toml` |
| `2333/tcp` | Exposed control port | Default rathole server control channel listener |
| `RUST_LOG` | `info` | Structured log verbosity (`error`, `warn`, `info`, `debug`, `trace`) |
| `TZ` | `Etc/UTC` | Container timezone |

---

## Healthcheck

```dockerfile
HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
    CMD ["/usr/local/bin/rathole", "--version"]
```

---

## Supply-Chain Verification

Every published digest across Docker Hub, GHCR, and GitLab Container Registry is keyless-signed with **Sigstore Cosign** (GitHub OIDC), attested with **SPDX** and **CycloneDX** SBOMs, and backed by **SLSA Build L3** provenance (`actions/attest-build-provenance`).

```bash
cosign verify \
  --certificate-identity-regexp="^https://github\.com/dgcosenza/rathole-docker/\.github/workflows/daily\.yml@refs/heads/main$" \
  --certificate-oidc-issuer="https://token.actions.githubusercontent.com" \
  ghcr.io/dgcosenza/rathole:latest

gh attestation verify oci://ghcr.io/dgcosenza/rathole:latest --owner dgcosenza
```

---

## Security

- **Preflight gates:** Every push and PR runs **Hadolint** (warning+), **ShellCheck**, **Zizmor**, **Gitleaks**, and **public-content/attribution/license** checks.
- **Zero fixable CVEs:** Every architecture must pass **Trivy** (`--ignore-unfixed`, all severities) and **Grype** on the Syft SPDX SBOM (`--only-fixed --fail-on negligible`) with **0 fixable findings**, plus a strict **Dive** efficiency gate (`>= 95%`, `<= 5%` wasted).
- **Cryptographic parity:** Pushed GHCR manifest `rootfs.diff_ids` are verified against the exact locally scanned image before signing and tag promotion.
- See [`SECURITY.md`](https://github.com/dgcosenza/rathole-docker/blob/main/SECURITY.md) for vulnerability reporting.

---

## Build Locally

```bash
git clone https://github.com/dgcosenza/rathole-docker.git
cd rathole-docker

docker buildx build \
  --platform linux/amd64 \
  --load \
  --build-arg IMAGE_CREATED="$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
  --build-arg IMAGE_REVISION="$(git rev-parse HEAD)" \
  -t dgcosenza/rathole:local \
  .

./tests/smoke.sh dgcosenza/rathole:local
```

---

## License

- **Packaging, Dockerfile, scripts, and CI workflows:** [MIT License](https://github.com/dgcosenza/rathole-docker/blob/main/LICENSE) - copyright **Daniel G. Cosenza from FNX Labs**.
- **Upstream application:** rathole (`Apache-2.0`) - see [`THIRD-PARTY-NOTICES.md`](https://github.com/dgcosenza/rathole-docker/blob/main/THIRD-PARTY-NOTICES.md) and [rathole upstream license](https://github.com/rathole-org/rathole/blob/main/LICENSE).
