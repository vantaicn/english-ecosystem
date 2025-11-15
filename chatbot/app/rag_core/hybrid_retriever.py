from langchain_core.documents import Document
from app.vector_store.service import get_vector_store
from app.es_store.client import search_es_documents
from app.rag_core.reranker import rerank_documents
import concurrent.futures

def hybrid_search(question: str, doc_type: str = None, top_k_final: int = 5) -> list[Document]:
    """
    Quy trình:
    1. Vector Search (PGVector) -> lấy 20 docs
    2. Keyword Search (Elasticsearch) -> lấy 20 docs
    3. Gộp lại (deduplicate)
    4. Reranking -> lấy top 5
    """
    
    # Cấu hình số lượng lấy sơ bộ (Recall phase)
    PRE_FETCH_K = 20
    
    # Bộ lọc metadata
    filter_dict = {"doc_type": doc_type} if doc_type else None

    # --- BƯỚC 1 & 2: CHẠY SONG SONG 2 SEARCH ENGINE ---
    vector_docs = []
    keyword_docs = []

    with concurrent.futures.ThreadPoolExecutor() as executor:
        # Task 1: Vector Search
        future_vector = executor.submit(_run_vector_search, question, PRE_FETCH_K, filter_dict)
        # Task 2: Keyword Search
        future_keyword = executor.submit(_run_keyword_search, question, PRE_FETCH_K, filter_dict)
        
        vector_docs = future_vector.result()
        keyword_docs = future_keyword.result()

    print(f"[Hybrid] Vector found: {len(vector_docs)} | Keyword found: {len(keyword_docs)}")

    # --- BƯỚC 3: GỘP VÀ LOẠI BỎ TRÙNG LẶP ---
    # Dùng nội dung page_content làm key để dedup (hoặc dùng ID nếu chắc chắn ID unique toàn cục)
    unique_docs_map = {}
    
    for doc in vector_docs:
        unique_docs_map[doc.page_content] = doc
        
    for doc in keyword_docs:
        if doc.page_content not in unique_docs_map:
            unique_docs_map[doc.page_content] = doc
            
    merged_docs = list(unique_docs_map.values())
    print(f"[Hybrid] Total unique docs before rerank: {len(merged_docs)}")

    # --- BƯỚC 4: RERANKING ---
    if not merged_docs:
        return []

    print("[Hybrid] Reranking...")
    final_docs = rerank_documents(question, merged_docs, top_k=top_k_final)
    
    return final_docs

def _run_vector_search(question, k, filter_dict):
    try:
        store = get_vector_store()
        # PGVector của langchain yêu cầu filter format cụ thể, ở đây giả định filter_dict truyền vào đúng chuẩn
        return store.similarity_search(question, k=k, filter=filter_dict)
    except Exception as e:
        print(f"[Vector Error] {e}")
        return []

def _run_keyword_search(question, k, filter_dict):
    return search_es_documents(question, k=k, filters=filter_dict)