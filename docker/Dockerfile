# Local image only: dokku builds with the herokuish buildpack.
# Not at the repo root, or dokku would switch to its Dockerfile builder.
FROM ghcr.io/astral-sh/uv:python3.12-bookworm-slim

# Rust is only needed on arm64 hosts (e.g. Apple Silicon Macs): python-geohash
# has no arm64 wheel there and builds from source. x86_64 gets a prebuilt wheel.
RUN apt-get update && apt-get install -y --no-install-recommends build-essential curl \
    && curl -sSf https://sh.rustup.rs | sh -s -- -y --profile minimal
ENV PATH=/app/.venv/bin:/root/.cargo/bin:$PATH

WORKDIR /app
COPY pyproject.toml uv.lock .python-version ./
RUN uv sync --locked --no-dev
