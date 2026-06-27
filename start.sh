#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKEND_DIR="$ROOT_DIR/src/backend"

cd "$ROOT_DIR"

if [[ ! -f .env.local ]]; then
  cp .env.example .env.local
  echo "Created .env.local from .env.example"
fi

if command -v uv >/dev/null 2>&1; then
  echo "Syncing backend virtualenv for local editor support..."
  (
    cd "$BACKEND_DIR"
    uv lock
    uv sync
  )
else
  echo "uv not found; skipping local virtualenv sync."
fi

echo "Starting Docker Compose stack..."
docker compose up --build
