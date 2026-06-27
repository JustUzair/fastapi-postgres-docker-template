from contextlib import asynccontextmanager

from fastapi import FastAPI

from db.db import init_db

@asynccontextmanager
async def lifespan(_: FastAPI):
    init_db()
    yield

app = FastAPI(lifespan=lifespan)

@app.get("/healthz")
def health_check():
    return {"status": "ok"}

if __name__ == "__main__":
    pass
