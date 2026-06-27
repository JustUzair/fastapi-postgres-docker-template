# Template Guide

This repository is a personal FastAPI starter template built for:

- `uv`-managed Python dependencies
- Docker-first local development
- PostgreSQL in Compose
- pgAdmin for database inspection
- SQLModel for lightweight ORM-backed apps

## What This Template Is

Use this template when you want to start a new FastAPI project without redoing:

- Python and dependency setup
- Docker and Compose wiring
- PostgreSQL container setup
- environment variable layout
- editor/venv alignment for a repo-root workspace

This is intentionally a small-app starter, not a large production framework.

## Repository Structure

```text
.
├── .env.example
├── Dockerfile
├── README.md
├── TEMPLATE.md
├── docker-compose.yml
├── pyrightconfig.json
├── start.sh
└── src
    ├── backend
    │   ├── db
    │   │   ├── db.py
    │   │   └── models.py
    │   ├── main.py
    │   ├── pyproject.toml
    │   └── uv.lock
    └── postgres
        └── Dockerfile
```

## How It Is Set Up

### Backend

- The Python project lives in `src/backend`.
- Dependencies are defined in `src/backend/pyproject.toml`.
- Locked versions live in `src/backend/uv.lock`.
- The FastAPI app entrypoint is `src/backend/main.py`.
- SQLModel engine/session setup lives in `src/backend/db/db.py`.
- Initial models live in `src/backend/db/models.py`.
- The default database URL expects the `psycopg` driver via `psycopg[binary]`.

### Containers

- Root `Dockerfile` builds the backend image.
- `docker-compose.yml` runs:
  - `app`
  - `postgres`
  - `pgadmin`
- The backend container mounts `./src/backend` to `/app` for reload during development.
- PostgreSQL uses a named volume for persisted container data.

### Environment Variables

- `.env.example` is the template source.
- `.env.local` is the machine-local file and should not be committed.
- The backend reads `DATABASE_URL`, which defaults to `postgresql+psycopg://...`.
- PostgreSQL reads `POSTGRES_DB`, `POSTGRES_USER`, `POSTGRES_PASSWORD`, and `POSTGRES_PORT`.
- pgAdmin reads `PGADMIN_EMAIL`, `PGADMIN_PASSWORD`, and `PGADMIN_PORT`.

## Startup Flow

Run:

```bash
./start.sh
```

The script does three things:

1. Creates `.env.local` from `.env.example` if missing.
2. Runs `uv lock` and `uv sync` inside `src/backend`.
3. Runs `docker compose up --build`.

This is useful because the local backend venv helps editor tooling even though the app itself runs in containers.

## Editor Setup

The repo includes:

- `.vscode/settings.json`
- `pyrightconfig.json`

These exist so a repo-root VS Code workspace still resolves the backend virtual environment correctly at:

```text
src/backend/.venv/bin/python
```

## Current Defaults

- App port: `8000`
- Postgres port: `5432`
- pgAdmin port: `5050`
- Health route: `/healthz`

## Intended Workflow For New Projects

1. Use this repo as the starting point.
2. Copy or create `.env.local`.
3. Run `./start.sh`.
4. Add models in `src/backend/db/models.py`.
5. Expand routes in `src/backend/main.py` or split them into modules as the app grows.
6. Add new dependencies with `uv add ...` from `src/backend`.

## Notes

- This template currently uses `SQLModel.metadata.create_all(...)` during app startup for simple projects.
- It does not include Alembic migrations.
- It is optimized for quick reuse and learning, not for large multi-service production apps.
