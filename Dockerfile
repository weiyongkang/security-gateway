# syntax=docker/dockerfile:1

ARG RUST_VERSION=1
ARG APP_NAME=security-gateway

################################################################################
# Stage 1: Build the Rust binary with dependency layer caching
################################################################################
FROM rust:${RUST_VERSION}-slim-bookworm AS builder

ARG APP_NAME
WORKDIR /app

# Install native build dependencies (adjust if OpenSSL/musl/etc. are needed)
RUN apt-get update && apt-get install -y --no-install-recommends \
    pkg-config \
    libssl-dev \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Cache dependencies separately from source code
COPY Cargo.toml Cargo.lock ./
RUN mkdir -p src \
    && echo "fn main() {}" > src/main.rs \
    && echo "" > src/lib.rs \
    && cargo build --release --locked \
    && rm -rf src

# Copy actual source code and build the final release binary
COPY src ./src
RUN touch src/main.rs src/lib.rs \
    && cargo build --release --locked --bin "${APP_NAME}" \
    && cp "target/release/${APP_NAME}" /usr/local/bin/app

################################################################################
# Stage 2: Minimal runtime image
################################################################################
FROM debian:bookworm-slim AS runtime

RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/* \
    && useradd --create-home --shell /usr/sbin/nologin appuser

WORKDIR /app
COPY --from=builder /usr/local/bin/app /usr/local/bin/security-gateway

USER appuser

EXPOSE 8080

ENTRYPOINT ["/usr/local/bin/security-gateway"]
