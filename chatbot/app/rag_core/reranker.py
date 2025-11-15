from FlagEmbedding import FlagReranker
from app.core.config import settings
import torch

class RerankerService:
    _instance = None

    @classmethod
    def get_instance(cls):
        if cls._instance is None:
            print(f"[Reranker] Đang tải model {settings.RERANKER_MODEL_NAME} (có thể mất vài phút)...")
            cls._instance = FlagReranker(settings.RERANKER_MODEL_NAME, use_fp16=True)
            print("[Reranker] Đã tải xong.")
        return cls._instance

def rerank_documents(query: str, docs: list, top_k: int = 5):
    """
    Hàm nhận vào list documents, chấm điểm với query và trả về top_k tốt nhất.
    """
    if not docs:
        return []

    reranker = RerankerService.get_instance()
    
    # Chuẩn bị cặp [query, content] để chấm điểm
    pairs = [[query, doc.page_content] for doc in docs]
    
    # Tính điểm (scores)
    scores = reranker.compute_score(pairs)
    
    # Gán điểm vào metadata để debug nếu cần
    for doc, score in zip(docs, scores):
        doc.metadata["rerank_score"] = score

    # Sắp xếp giảm dần theo điểm
    # Zip docs và scores lại, sort, rồi lấy docs ra
    ranked_results = sorted(zip(docs, scores), key=lambda x: x[1], reverse=True)
    
    # Lấy top_k document
    top_docs = [doc for doc, score in ranked_results[:top_k]]
    
    return top_docs