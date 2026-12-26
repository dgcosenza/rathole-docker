# Third-Party Notices

This repository's packaging, build scripts, and CI workflows are licensed under the **MIT License** by **Daniel G. Cosenza from FNX Labs** (see [`LICENSE`](LICENSE)).

The built OCI container image bundles and distributes the following third-party open-source software under their respective upstream licenses:

## Upstream Application

- **rathole** (`rathole-org/rathole`)
  - Project URL: https://github.com/rathole-org/rathole
  - License: `Apache-2.0` (https://github.com/rathole-org/rathole/blob/main/LICENSE)
  - In-image copy: `/usr/share/doc/rathole-notices/LICENSE`

## Base Operating System & Runtime Dependencies

- **Debian 13 (`trixie-slim`)** base packages (`ca-certificates`, `libssl3t64`, `tzdata`, and glibc runtime) and statically linked Rust crates (`tokio`, `snowstorm`, `tokio-native-tls`, `tokio-tungstenite`, `clap`, `serde`, `toml`, `tracing`, `notify`, and transitive dependencies): Various open-source licenses (Apache-2.0, MIT, BSD, ISC, OpenSSL, GPL, LGPL); full package inventory and license metadata are included in the published SPDX and CycloneDX SBOMs attached to every GitHub Release and OCI registry attestation.
