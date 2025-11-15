import psycopg2
from app.db.loader import get_connection 
def save_chat_message(user_id: int, role: str, message: str) -> bool:
    """
    Lưu một tin nhắn vào database.
    
    Args:
        user_id (int): ID người dùng.
        role (str): Vai trò ('user' hoặc 'assistant'/'bot').
        message (str): Nội dung tin nhắn.
        
    Returns:
        bool: True nếu lưu thành công, False nếu lỗi.
    """
    conn = get_connection()
    try:
        with conn.cursor() as cur:
            query = """
                INSERT INTO chat_history (user_id, role, message)
                VALUES (%s, %s, %s)
            """
            cur.execute(query, (user_id, role, message))
            
            conn.commit() 
            return True

    except Exception as e:
        print(f" [DB Error] Không thể lưu tin nhắn: {e}")
        conn.rollback()
        return False
    finally:
        conn.close()