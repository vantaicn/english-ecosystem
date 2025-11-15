import sys
import os
sys.path.append(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from app.db.loader import load_all_documents
from app.vector_store.service import get_vector_store
from app.es_store.client import index_documents_to_es

def run_ingestion():
    print("--- BẮT ĐẦU QUÁ TRÌNH NẠP DỮ LIỆU (HYBRID) ---")
    
    # 1. Load Data từ DB
    documents = load_all_documents()
    if not documents:
        return

    # # 2. Nạp vào PGVector (Sử dụng model embedding từ .env trong get_vector_store)
    print("\n1. [Vector Store] Đang nạp vào Postgres (PGVector)...")
    vector_store = get_vector_store()
    vector_store.add_documents(documents)
    print("   -> Xong Postgres.")

    # 3. Nạp vào Elasticsearch (Keyword)
    print("\n2. [Keyword Store] Đang nạp vào Elasticsearch...")
    index_documents_to_es(documents)
    print("   -> Xong Elasticsearch.")

    print("\n--- HOÀN TẤT TOÀN BỘ ---")

if __name__ == "__main__":
    run_ingestion()