# FastAPI Tutorial Starter

FastAPI starter template with:

- `uv` for Python dependency management
- Docker Compose for app and PostgreSQL
- pgAdmin for local DB inspection
- SQLModel for simple ORM-backed experiments
- `psycopg[binary]` as the PostgreSQL driver for the default SQLAlchemy URL

## Start

```bash
./start.sh
```

## Services

- FastAPI app: `http://localhost:8000`
- Health check: `http://localhost:8000/healthz`
- pgAdmin: `http://localhost:5050`

## Template Guide

See [TEMPLATE.md](./TEMPLATE.md) for:

- repository structure
- environment variable setup
- container and backend wiring
- editor and virtualenv setup
- intended workflow when reusing this template
