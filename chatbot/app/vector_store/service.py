from langchain_postgres import PGVector
from app.core.config import settings
from app.rag_core.embedding import get_embedding_model

def get_vector_store() -> PGVector:
    """
    Khởi tạo và trả về một đối tượng PGVector store.
    Nó sẽ kết nối tới Postgres và sử dụng collection đã định nghĩa.
    """
    connection_string = settings.get_postgres_connection_string()
    collection_name = settings.PGVECTOR_COLLECTION_NAME
    embeddings = get_embedding_model()

    store = PGVector.from_existing_index(
        connection=connection_string,
        collection_name=collection_name,
        embedding=embeddings,
    )
    return store

def initialize_vector_store():
    """
    (Chạy một lần) Đảm bảo extension 'vector' tồn tại trong DB.
    Bạn PHẢI chạy câu lệnh này trong DB của mình:
    CREATE EXTENSION IF NOT EXISTS vector;
    """
    try:
        store = get_vector_store()
        print("Kết nối PGVector thành công.")
    except Exception as e:
        print(f"Lỗi khi khởi tạo PGVector: {e}")
        print("Vui lòng kiểm tra kết nối DB và đảm bảo extension 'vector' đã được cài đặt.")