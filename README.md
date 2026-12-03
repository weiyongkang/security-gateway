# security-gateway

[![CI](https://github.com/weiyongkang/security-gateway/actions/workflows/ci.yml/badge.svg)](https://github.com/weiyongkang/security-gateway/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

A security gateway service written in Rust.

## Project Structure

```text
.
├── .github/
│   ├── ISSUE_TEMPLATE/
│   │   ├── bug_report.md
│   │   └── feature_request.md
│   ├── workflows/
│   │   ├── ci.yml               # Rust fmt, clippy, test, release build & Docker build check
│   │   └── release.yml          # Tag-triggered GitHub Release & GHCR Docker image publish
│   ├── dependabot.yml           # Automated dependency updates (Cargo, Actions, Docker)
│   └── pull_request_template.md
├── src/
│   ├── lib.rs                   # Core library & unit tests
│   └── main.rs                  # Binary entry point
├── tests/
│   └── integration_test.rs      # Integration tests
├── Cargo.toml
├── Cargo.lock
├── Dockerfile                   # Multi-stage Rust build with minimal runtime image
├── .dockerignore
├── .gitignore
├── rustfmt.toml
├── LICENSE
└── README.md
```

## Quick Start

### Prerequisites

- Rust 1.85+ (Edition 2024)
- Docker (optional, for container builds)

### Build & Run

```bash
cargo run
```

### Format, Lint & Test

```bash
cargo fmt --all -- --check
cargo clippy --all-targets --all-features -- -D warnings
cargo test --all-targets --all-features
```

### Build with Docker

```bash
docker build -t security-gateway:local .
docker run --rm -p 8080:8080 security-gateway:local
```

## CI/CD Workflows

- **CI (`.github/workflows/ci.yml`)**: Runs on every push and pull request to `main`, executing `rustfmt`, `clippy`, unit/integration/doc tests, release build, and Docker image build verification.
- **Release (`.github/workflows/release.yml`)**: Triggered by pushing a semver tag (e.g., `git tag v0.1.0 && git push origin v0.1.0`), building release binaries for GitHub Releases and publishing Docker images to `ghcr.io`.

## License

This project is licensed under the [MIT License](LICENSE).
