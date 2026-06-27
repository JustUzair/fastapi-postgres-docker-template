import os

from sqlmodel import create_engine, SQLModel, Session

from db import models

DATABASE_URL = os.getenv("DATABASE_URL")
if not DATABASE_URL:
    raise ValueError("DATABASE_URL environment variable is not set.")
engine = create_engine(str(DATABASE_URL))

def init_db():
    # Importing models ensures SQLModel metadata is populated before create_all().
    _ = models
    SQLModel.metadata.create_all(engine)

def get_session():
    with Session(engine) as session:
        yield session
