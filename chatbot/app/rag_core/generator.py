from langchain_google_genai import ChatGoogleGenerativeAI
from app.core.config import settings

def get_llm():
    """
    Khởi tạo và trả về model Gemini (LLM) để sinh câu trả lời.
    """
    return ChatGoogleGenerativeAI(
        model=settings.GENERATOR_MODEL_NAME,
        google_api_key=settings.GEMINI_API_KEY,
        temperature=0.3 # Giảm nhiệt độ để câu trả lời bám sát context
    )