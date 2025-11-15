from langchain_google_genai import GoogleGenerativeAIEmbeddings
from app.core.config import settings

def get_embedding_model():
    """
    Khởi tạo và trả về model embedding của Google.
    Model này hoạt động tốt với Tiếng Việt.
    """
    if not settings.GEMINI_API_KEY:
        raise ValueError("GEMINI_API_KEY chưa được cài đặt trong .env")
        
    return GoogleGenerativeAIEmbeddings(
        model=settings.EMBEDDING_MODEL_NAME,
        google_api_key=settings.GEMINI_API_KEY
    )