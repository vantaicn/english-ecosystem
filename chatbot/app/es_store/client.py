from elasticsearch import Elasticsearch, BadRequestError
from app.core.config import settings
from langchain_core.documents import Document

def get_es_client():
    return Elasticsearch(
        hosts=[f"http://{settings.ELASTIC_HOST}:{settings.ELASTIC_PORT}"],
        verify_certs=False,
        ssl_show_warn=False
    )

def index_documents_to_es(documents):
    """Lưu documents vào Elasticsearch với cấu hình Mapping chuẩn"""
    es = get_es_client()
    index_name = settings.ELASTIC_INDEX
    
    # 1. ĐỊNH NGHĨA MAPPING
    index_body = {
        "settings": {
            "number_of_shards": 1,
            "number_of_replicas": 0  # Để 0 vì chạy local 1 node (tiết kiệm bộ nhớ)
        },
        "mappings": {
            "properties": {
                "content": {
                    "type": "text",      # type 'text' cho phép tìm kiếm full-text (keyword match)
                    "analyzer": "standard" 
                },
                "metadata": {
                    "type": "object",    # Metadata chứa nhiều trường con (id, doc_type...)
                    "dynamic": True      # Tự động nhận diện các trường mới trong metadata
                }
            }
        }
    }
    
    # 2. TẠO INDEX AN TOÀN (Safe Creation)
    try:
        # Kiểm tra tồn tại trước
        if not es.indices.exists(index=index_name):
            es.indices.create(index=index_name, body=index_body)
            print(f"[ES] Đã khởi tạo index mới: '{index_name}'")
        else:
            print(f"[ES] Index '{index_name}' đã tồn tại. Sẵn sàng nạp dữ liệu.")
            
    except BadRequestError:
        # Bắt lỗi 400: Phòng trường hợp nhiều tiến trình cùng tạo 1 lúc (Race Condition)
        # Hoặc index đã tồn tại nhưng check failed
        print(f"[ES] Index '{index_name}' đã tồn tại (hoặc lỗi cấu hình nhẹ). Bỏ qua.")
    except Exception as e:
        print(f"[ES Critical Error] Không thể tạo index: {e}")
        return # Dừng nếu lỗi nghiêm trọng

    # 3. INDEX DỮ LIỆU (BULK - Tùy chọn tối ưu)
    print(f"[ES] Đang index {len(documents)} tài liệu...")
    
    for doc in documents:
        try:
            body = {
                "content": doc.page_content,
                "metadata": doc.metadata
            }
            # Dùng ID từ metadata để tránh trùng lặp dữ liệu khi chạy lại script
            # Ưu tiên id của database, nếu không có thì dùng post_id, policy_id...
            doc_id = str(doc.metadata.get("id") or doc.metadata.get("post_id") or doc.metadata.get("policy_id"))
            
            es.index(index=index_name, body=body, id=doc_id)
        except Exception as e:
            print(f"[ES Warning] Lỗi khi index doc {doc.metadata}: {e}")
            
    print("[ES] Hoàn tất index.")


def search_es_documents(query: str, k: int = 20, filters: dict = None) -> list[Document]:
    """Tìm kiếm keyword (BM25)"""
    es = get_es_client()
    
    must_conditions = [
        {"match": {"content": query}} # Keyword search
    ]
    
    # Thêm bộ lọc metadata (nếu có)
    if filters:
        for key, value in filters.items():
            must_conditions.append({"term": {f"metadata.{key}.keyword": value}})

    body = {
        "size": k,
        "query": {
            "bool": {
                "must": must_conditions
            }
        }
    }
    
    try:
        res = es.search(index=settings.ELASTIC_INDEX, body=body)
        hits = res['hits']['hits']
        
        docs = []
        for hit in hits:
            source = hit['_source']
            docs.append(Document(
                page_content=source['content'],
                metadata=source['metadata']
            ))
        return docs
    except Exception as e:
        print(f"[ES Error] {e}")
        return []