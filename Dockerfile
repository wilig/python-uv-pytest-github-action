FROM python:3.13-slim

LABEL "com.github.actions.name"="GitHub Action for Python Pytest UV based Projects"
LABEL "com.github.actions.description"="Run pytest commands on python slim image with uv"
LABEL "com.github.actions.icon"="code"
LABEL "com.github.actions.color"="black"

# Install uv
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

# Install pytest and common plugins with latest versions
RUN uv pip install --system pytest pytest-cov pytest-mock pytest-randomly

COPY entrypoint.sh /
RUN chmod +x /entrypoint.sh
ENTRYPOINT ["/entrypoint.sh"]
