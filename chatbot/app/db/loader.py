import psycopg2
import psycopg2.extras
from app.core.config import settings
from datetime import datetime, timedelta
from typing import List, Optional
from langchain_core.documents import Document
from langchain_text_splitters import RecursiveCharacterTextSplitter

# Cấu hình bộ chia văn bản (Chunking Strategy) cho nội dung dài (Posts, System)
# chunk_size=1000: Kích thước mỗi đoạn khoảng 1000 ký tự (phù hợp với đa số model embedding)
# chunk_overlap=200: Trùng lặp 200 ký tự giữa các đoạn để giữ ngữ cảnh liên tục
text_splitter = RecursiveCharacterTextSplitter(
    chunk_size=1000,
    chunk_overlap=200,
    separators=["\n\n", "\n", ".", " ", ""]
)

def get_connection():
    """Lấy kết nối psycopg2 dựa trên cấu hình."""
    conn_params = settings.get_psycopg2_connection_params()
    conn = psycopg2.connect(**conn_params)
    return conn

# ==============================================================================
# 0. LOAD LỊCH SỬ CHAT
# ==============================================================================
def format_chat_history_for_llm(history_rows) -> list:
    """
    Chuyển đổi list rows từ DB thành list các chuỗi hội thoại.
    Mỗi phần tử trong list trả về là trọn vẹn 1 lượt nói (bao gồm cả xuống dòng bên trong).
    """
    if not history_rows:
        return []

    formatted_blocks = []
    last_timestamp = None

    # Mapping role
    role_map = {
        "user": "User",
        "chatbot": "AI",
        "assistant": "AI"
    }

    for row in history_rows:
        role_db, message, timestamp = row
        
        role_display = role_map.get(role_db.lower(), role_db.capitalize())

        time_context_prefix = ""
        if last_timestamp:
            time_diff = timestamp - last_timestamp
            if time_diff > timedelta(hours=24):
                time_context_prefix = f"--- (Thời gian trôi qua: {time_diff.days} ngày sau) ---\n"
        
        # TẠO BLOCK: Kết hợp Prefix thời gian + Role + Message (giữ nguyên \n trong message)
        full_block = f"{time_context_prefix}{role_display}: {message}"
        
        # Thêm cả cục này vào danh sách
        formatted_blocks.append(full_block)

        # Cập nhật timestamp
        last_timestamp = timestamp

    # Trả về danh sách (List) 
    return formatted_blocks

def get_user_chat_history(
    user_id: int, 
    limit: int = 10, 
    start_date: Optional[datetime] = None, 
    end_date: Optional[datetime] = None
) -> str:
    """
    Load lịch sử chat của user và format string cho LLM.
    
    Args:
        user_id (int): ID người dùng (Bắt buộc).
        limit (int): Số lượng tin nhắn tối đa lấy về (Mặc định 10).
        start_date (datetime): Lọc từ ngày.
        end_date (datetime): Lọc đến ngày.
    
    Returns:
        str: Chuỗi lịch sử hội thoại đã format.
    """
    conn = get_connection()
    chat_history_str = ""
    
    try:
        with conn.cursor() as cur:
            # 1. Xây dựng câu query cơ bản
            query = """
                SELECT role, message, created_date 
                FROM chat_history 
                WHERE user_id = %s
            """
            params = [user_id]

            # 2. Thêm điều kiện thời gian (Optional)
            if start_date:
                query += " AND created_date >= %s"
                params.append(start_date)
            
            if end_date:
                query += " AND created_date <= %s"
                params.append(end_date)

            # 3. Sắp xếp và Limit
            final_query = f"""
                SELECT * FROM (
                    {query}
                    ORDER BY created_date DESC
                    LIMIT %s
                ) AS subquery
                ORDER BY created_date ASC;
            """
            params.append(limit)

            cur.execute(final_query, tuple(params))
            rows = cur.fetchall()
            
            # 4. Format dữ liệu
            chat_history_str = format_chat_history_for_llm(rows)

    except Exception as e:
        print(f"Error loading chat history: {e}")
        return ""
    finally:
        conn.close()

    return chat_history_str

# ==============================================================================
# 1. LOADER CHO TỪ VỰNG (Ngắn - Không cần chunking)
# ==============================================================================
def load_vocabularies_as_documents() -> List[Document]:
    sql_query = """
    SELECT v.id, v.word, v.meaning, v.definition, v.example, v.ipa, 
           v.part_of_speech, v.level, v.label, t.name as topic_name
    FROM vocabularies v
    JOIN topics t ON v.topic_id = t.id;
    """
    conn = get_connection()
    cur = conn.cursor(cursor_factory=psycopg2.extras.DictCursor)
    documents = []
    
    try:
        cur.execute(sql_query)
        rows = cur.fetchall()
        for row in rows:
            # Tạo content ngữ nghĩa phong phú để search tốt hơn
            content = (
                f"Vocabulary: {row['word']} ({row['part_of_speech']}).\n"
                f"IPA: /{row['ipa']}/.\n"
                f"Meaning: {row['meaning']}.\n"
                f"Definition: {row['definition']}.\n"
                f"Topic: {row['topic_name']}."
            )
            if row['example']:
                content += f"\nExample: {row['example']}"

            metadata = {
                "id": row['id'],
                "topic": row['topic_name'],
                "level": row['level'],
                "label": row['label'],
                "doc_type": "vocabulary" 
            }
            documents.append(Document(page_content=content, metadata=metadata))
    except Exception as e:
        print(f"Lỗi tải vocabularies: {e}")
    finally:
        cur.close(); conn.close()
    
    print(f"Đã tải {len(documents)} từ vựng.")
    return documents

# ==============================================================================
# 2. LOADER CHO NGỮ PHÁP (Ngắn/Trung bình - Không cần chunking phức tạp)
# ==============================================================================
def load_grammars_as_documents() -> List[Document]:
    sql_query = "SELECT id, name, content, example, label FROM grammars;"
    conn = get_connection()
    cur = conn.cursor(cursor_factory=psycopg2.extras.DictCursor)
    documents = []
    
    try:
        cur.execute(sql_query)
        rows = cur.fetchall()
        for row in rows:
            content = (
                f"Grammar Point: {row['name']}.\n"
                f"Explanation: {row['content']}.\n"
                f"Example: {row['example'] or 'None'}"
            )
            metadata = {
                "id": row['id'],
                "label": row['label'],
                "doc_type": "grammar"
            }
            documents.append(Document(page_content=content, metadata=metadata))
    except Exception as e:
        print(f"Lỗi tải grammars: {e}")
    finally:
        cur.close(); conn.close()

    print(f"Đã tải {len(documents)} điểm ngữ pháp.")
    return documents

# ==============================================================================
# 3. LOADER CHO PHÁT ÂM (Ngắn - Không cần chunking)
# ==============================================================================
def load_pronunciations_as_documents() -> List[Document]:
    sql_query = """
    SELECT id, ipa, explanation, differentiation, example 
    FROM pronunciations;
    """
    conn = get_connection()
    cur = conn.cursor(cursor_factory=psycopg2.extras.DictCursor)
    documents = []
    
    try:
        cur.execute(sql_query)
        rows = cur.fetchall()
        for row in rows:
            content = (
                f"Pronunciation IPA: /{row['ipa']}/.\n"
                f"Guide: {row['explanation']}.\n"
                f"Differentiation: {row['differentiation'] or 'None'}.\n"
                f"Example: {row['example'] or 'None'}"
            )
            metadata = {
                "id": row['id'],
                "ipa": row['ipa'],
                "doc_type": "pronunciation"
            }
            documents.append(Document(page_content=content, metadata=metadata))
    except Exception as e:
        print(f"Lỗi tải pronunciations: {e}")
    finally:
        cur.close(); conn.close()

    print(f"Đã tải {len(documents)} bài học phát âm.")
    return documents

# ==============================================================================
# 4. LOADER CHO BÀI ĐĂNG (Dài - CẦN CHUNKING)
# ==============================================================================
def load_posts_as_documents() -> List[Document]:
    """
    Bài đăng có thể rất dài, cần chia nhỏ (chunking) để vector search hiệu quả.
    """
    sql_query = """
    SELECT p.id, p.content, p.slug, p.created_at, t.name as topic_name
    FROM posts p
    JOIN topics t ON p.topic_id = t.id
    WHERE p.status = 'PUBLISHED'; -- Chỉ lấy bài đã public
    """
    conn = get_connection()
    cur = conn.cursor(cursor_factory=psycopg2.extras.DictCursor)
    documents = []
    
    try:
        cur.execute(sql_query)
        rows = cur.fetchall()
        for row in rows:
            full_text = (
                f"Post Title/Topic: {row['topic_name']}.\n"
                f"Content: {row['content']}"
            )
            
            # Metadata gốc cho bài viết 
            base_metadata = {
                "post_id": row['id'],
                "topic": row['topic_name'],
                "slug": row['slug'],
                "doc_type": "post",
                "created_at": str(row['created_at'])
            }
            
            # Thực hiện CHUNKING
            chunks = text_splitter.create_documents(
                texts=[full_text], 
                metadatas=[base_metadata]
            )
            
            # Thêm thông tin chunk_index để biết thứ tự đoạn văn nếu cần
            for i, chunk in enumerate(chunks):
                chunk.metadata['chunk_index'] = i
                documents.append(chunk)
                
    except Exception as e:
        print(f"Lỗi tải posts: {e}")
    finally:
        cur.close(); conn.close()

    print(f"Đã tải và chia nhỏ {len(documents)} đoạn văn từ bài đăng.")
    return documents

# ==============================================================================
# 5. LOADER CHO HỆ THỐNG/CHÍNH SÁCH (Dài - CẦN CHUNKING)
# ==============================================================================
def load_system_policies_as_documents() -> List[Document]:
    """
    Chính sách và điều khoản thường dài, cần chunking.
    """
    sql_query = "SELECT id, policy_type, content, updated_at FROM policies;"
    conn = get_connection()
    cur = conn.cursor(cursor_factory=psycopg2.extras.DictCursor)
    documents = []
    
    try:
        cur.execute(sql_query)
        rows = cur.fetchall()
        for row in rows:
            full_text = (
                f"Policy Type: {row['policy_type']}.\n"
                f"Content: {row['content']}"
            )
            
            base_metadata = {
                "policy_id": row['id'],
                "policy_type": row['policy_type'],
                "doc_type": "system",
                "updated_at": str(row['updated_at'])
            }
            
            # Thực hiện CHUNKING
            chunks = text_splitter.create_documents(
                texts=[full_text], 
                metadatas=[base_metadata]
            )
            
            documents.extend(chunks)
            
    except Exception as e:
        print(f"Lỗi tải policies: {e}")
    finally:
        cur.close(); conn.close()

    print(f"Đã tải và chia nhỏ {len(documents)} đoạn văn từ chính sách hệ thống.")
    return documents

# ==============================================================================
# HÀM TỔNG HỢP
# ==============================================================================
def load_all_documents() -> List[Document]:
    """Gọi tất cả các loader và gộp thành một danh sách duy nhất."""
    all_docs = []
    all_docs.extend(load_vocabularies_as_documents())
    all_docs.extend(load_grammars_as_documents())
    all_docs.extend(load_pronunciations_as_documents())
    all_docs.extend(load_posts_as_documents())
    all_docs.extend(load_system_policies_as_documents())
    
    print(f"--- TỔNG CỘNG: {len(all_docs)} documents sẵn sàng để embedding ---")
    return all_docs