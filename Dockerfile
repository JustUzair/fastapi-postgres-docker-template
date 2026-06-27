# Backend 
FROM python:3.14.6-slim
WORKDIR /app
ENV UV_PROJECT_ENVIRONMENT=/usr/local
COPY --from=ghcr.io/astral-sh/uv:latest /uv /usr/local/bin/


COPY src/backend/pyproject.toml /app/pyproject.toml
COPY src/backend/uv.lock /app/uv.lock
RUN uv sync --frozen --no-dev

COPY src/backend/ .
CMD ["uv", "run", "uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
