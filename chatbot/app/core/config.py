import os
from pydantic_settings import BaseSettings
from dotenv import load_dotenv

load_dotenv()

class Settings(BaseSettings):
    # DB
    DB_HOST: str = os.getenv("DB_HOST", "localhost")
    POSTGRES_CONTAINER_PORT: int = int(os.getenv("POSTGRES_CONTAINER_PORT", 5432))
    DB_NAME: str = os.getenv("DB_NAME")
    DB_USERNAME: str = os.getenv("DB_USERNAME")
    DB_PASSWORD: str = os.getenv("DB_PASSWORD")

    GEMINI_API_KEY: str = os.getenv("GEMINI_API_KEY")

    EMBEDDING_MODEL_NAME: str = os.getenv("EMBEDDING_MODEL_NAME")
    GENERATOR_MODEL_NAME: str = os.getenv("GENERATOR_MODEL_NAME")
    ROUTER_MODEL_NAME: str = os.getenv("ROUTER_MODEL_NAME", "gemini-2.5-flash")

    PGVECTOR_COLLECTION_NAME: str = os.getenv("PGVECTOR_COLLECTION_NAME")

    RAG_HOST: str = os.getenv("RAG_HOST", "0.0.0.0")
    RAG_PORT: int = int(os.getenv("RAG_PORT", 8000))
    RESPONSE_MODE: str = os.getenv("RESPONSE_MODE", "stream")

    ELASTIC_HOST: str = os.getenv("ELASTIC_HOST", "localhost")
    ELASTIC_PORT: int = int(os.getenv("ELASTIC_PORT", 9200))
    ELASTIC_INDEX: str = "rag_documents"

    RERANKER_MODEL_NAME: str = os.getenv("RERANKER_MODEL_NAME", "BAAI/bge-reranker-v2-m3")

    def get_postgres_connection_string(self) -> str:
        return f"postgresql+psycopg2://{self.DB_USERNAME}:{self.DB_PASSWORD}@{self.DB_HOST}:{self.POSTGRES_CONTAINER_PORT}/{self.DB_NAME}"
    
    def get_psycopg2_connection_params(self) -> dict:
        return {
            "host": self.DB_HOST,
            "port": self.POSTGRES_CONTAINER_PORT,
            "database": self.DB_NAME,
            "user": self.DB_USERNAME,
            "password": self.DB_PASSWORD,
        }

settings = Settings()