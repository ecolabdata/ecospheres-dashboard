# Local image only: on dokku the app is built by the herokuish buildpack from uv.lock.
# Kept out of the repo root so dokku doesn't switch to its Dockerfile builder.
FROM ghcr.io/astral-sh/uv:python3.12-bookworm-slim AS build
# python-geohash has no arm64 wheel and builds with Rust
RUN apt-get update && apt-get install -y --no-install-recommends build-essential curl ca-certificates \
    && rm -rf /var/lib/apt/lists/*
RUN curl -sSf https://sh.rustup.rs | sh -s -- -y --profile minimal
ENV PATH=/root/.cargo/bin:$PATH UV_LINK_MODE=copy UV_COMPILE_BYTECODE=1
WORKDIR /app
COPY pyproject.toml uv.lock .python-version ./
RUN uv sync --locked --no-dev

FROM python:3.12-slim-bookworm
COPY --from=build /app/.venv /app/.venv
ENV PATH=/app/.venv/bin:$PATH
WORKDIR /app
COPY superset_config.py robots.txt ./
