FROM ghcr.io/astral-sh/uv:python3.14-trixie-slim@sha256:4648f52de7c1fa4f0c72f5db9e57aac7eb079ffa2c0be692b7fe39ac0fd50fd3 AS build

ARG FETCH_VERSION=2026.12.5
ENV UV_COMPILE_BYTECODE=1 UV_LINK_MODE=copy

RUN uv venv /app/.venv && \
    uv pip install --python /app/.venv/bin/python "mcp-server-fetch==${FETCH_VERSION}"


FROM python:3.14-slim-trixie@sha256:03d49e06b761277805c529646a538515c22d7b1e2240fc62b704b0e027a2ae2e

COPY --from=build /app/.venv /app/.venv

ENV PATH=/app/.venv/bin:$PATH PYTHONDONTWRITEBYTECODE=1

USER 65534:65534

ENTRYPOINT ["mcp-server-fetch"]
