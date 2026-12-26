# Security policy

Maintainer: Daniel G. Cosenza from FNX Labs.

## Supported versions

Only the `latest` and newest `<version>` tags are supported. The image is rebuilt daily from `debian:trixie-slim` with a full `apt-get upgrade`, the latest stable Rust toolchain, updated Cargo dependencies, and the latest stable rathole release.

## Reporting a vulnerability

Open a private security advisory at
<https://github.com/dgcosenza/rathole-docker/security/advisories/new>. Please do not open a public issue for an undisclosed vulnerability.

## What this repository covers

This repository owns the packaging layer: the Dockerfile, healthcheck, smoke tests, CI workflow, and published tags. Vulnerabilities in rathole itself should also be reported upstream via <https://github.com/rathole-org/rathole/security>.

## Scanning and gates

* **Trivy:** the build fails on any fixable vulnerability of **any severity** across OS packages and libraries. Full reports are attached as 90-day artifacts and SARIF results are uploaded to GitHub code scanning.
* **Grype:** runs as a blocking gate (`--only-fixed --fail-on negligible`, all severities) against the Syft SPDX SBOM, with reports archived for 90 days.
* **SBOM & Provenance:** SPDX and CycloneDX SBOMs are generated with Syft, attested with keyless Cosign OIDC, and backed by SLSA Build Level 3 provenance.
* **Least-privilege runtime:** runs as `rathole` (`10001:10001`), verified with `--network none`, `--read-only`, `--cap-drop ALL`, and `--security-opt no-new-privileges:true`, with Rust build toolchains and development headers excluded from the final image.

## Hardening recommendations

* Pin CI/CD and production references by `@sha256:<digest>`.
* Run with `--read-only`, `--cap-drop ALL`, and `--security-opt no-new-privileges:true`, mounting configuration files read-only (`:ro`) into `/etc/rathole`.
* Enable encrypted transport (`noise` with a unique X25519 keypair from `rathole --genkey`, or `tls` with mutual/CA-verified certificates) and rotate `default_token` / per-service tokens regularly.
