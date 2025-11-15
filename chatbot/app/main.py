from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from app.api.v1.endpoints import chat

app = FastAPI(
    title="RAG Chatbot API",
    description="API cho chatbot RAG sử dụng Gemini và PGVector."
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],  # hoặc ["http://localhost:5500"] nếu bạn muốn an toàn hơn
    allow_credentials=True,
    allow_methods=["*"], 
    allow_headers=["*"],
)

# Gắn router API
app.include_router(chat.router, prefix="/api/v1", tags=["Chat"])

@app.get("/", tags=["Health"])
def read_root():
    return {"status": "ok"}

if __name__ == "__main__":
    import uvicorn
    from app.core.config import settings
    uvicorn.run(
        app, 
        host=settings.RAG_HOST, 
        port=settings.RAG_PORT
    )