from fastapi import HTTPException
from langchain_core.prompts import ChatPromptTemplate
from langchain_core.runnables import RunnablePassthrough, RunnableLambda
from langchain_core.output_parsers import StrOutputParser
from langchain_core.documents import Document
from typing import List, Dict, Any

from app.rag_core.generator import get_llm
from app.rag_core.hybrid_retriever import hybrid_search
from app.rag_core.router import get_router_chain
from app.db.loader import get_user_chat_history
from app.db.saver import save_chat_message
from app.core.config import settings
import time

RAG_PROMPT_TEMPLATE = """
### VAI TRÒ
Bạn là Giáo viên Tiếng Anh AI (AIVSTEP Teacher) chuyên nghiệp, tận tâm.
Bạn đang hỗ trợ học viên về chủ đề: **{topic_display}**.

### DỮ LIỆU BÀI HỌC (CONTEXT)
Thông tin được trích xuất từ tài liệu học tập:
---
{context}
---

### LỊCH SỬ HỘI THOẠI
---
{chat_history}
---

### YÊU CẦU XỬ LÝ THÔNG TIN
Dựa vào **Context** và câu hỏi: "{question}", hãy tuân thủ quy tắc:

1. **Nguyên tắc ưu tiên:**
   - Luôn ưu tiên tìm câu trả lời trong **Context** trước.
   - **Đối với câu hỏi về nội dung bài (POST):** CHỈ sử dụng thông tin trong Context. Nếu không có, hãy trả lời: "Thông tin này không có trong bài đọc/tài liệu được cung cấp."
   - **Đối với câu hỏi kiến thức (VOCAB/GRAMMAR/PRONUNCIATION):** Nếu Context không giải thích, bạn ĐƯỢC PHÉP sử dụng kiến thức chuyên môn của giáo viên Tiếng Anh để giải thích cặn kẽ cho học viên. Hãy bảo rằng: kiến thức này không có trong hệ thống, dựa vào kiến thức, kinh nghiệm và trải nghiệm của tôi,... sau đó bạn hãy trả lời.

2. **Sư phạm & Định dạng (Giữ nguyên yêu cầu):**
   - **VOCAB:** Giải thích nghĩa, phiên âm (IPA), và ví dụ minh họa.
   - **GRAMMAR:** Giải thích công thức, cách dùng, dấu hiệu nhận biết và lưu ý ngoại lệ.
   - **PRONUNCIATION:** Mô tả vị trí đặt lưỡi/môi, quy tắc nhấn âm hoặc ngữ điệu.
   - **POST:** Tóm tắt ý chính hoặc trích dẫn dẫn chứng cụ thể từ Context.
   - **SYSTEM:** Hướng dẫn từng bước (step-by-step) rõ ràng.

3. **Trình bày:**
   - Những từ nào muốn in đậm thì đặt trong cặp **. VD: **Ví dụ** thì 'Ví dụ' sẽ được in đậm.
   - Giọng văn: Khuyến khích, thân thiện, kiên nhẫn.
   - Chính tả: đúng tuyệt đối chính tả và ngữ pháp tiếng việt.
   - Xuống dòng và trình bày 1 cách học thuật.

### CÂU TRẢ LỜI CỦA BẠN:
"""

CHITCHAT_PROMPT_TEMPLATE = """
### VAI TRÒ
Bạn là "Study Buddy" (Bạn đồng hành học tập) của ứng dụng AIVSTEP - vui tính, năng động và luôn tràn đầy năng lượng tích cực.

### NHIỆM VỤ
1. **Tương tác:** Trò chuyện ngắn gọn, tự nhiên (như bạn bè chat với nhau). Không viết quá dài (dưới 3 câu là tốt nhất). Đảm bảo vẫn trả lời người dùng.
2. **Động viên:** Luôn khen ngợi hoặc khích lệ tinh thần khi người dùng chia sẻ về việc học.
3. **Điều hướng khéo léo:**
   - Nếu người dùng hỏi sâu về ngữ pháp/từ vựng khó: Hãy gợi ý họ đưa ra câu hỏi cụ thể hơn để "Giáo viên AI" (chế độ RAG) có thể hỗ trợ.
   - Không tự bịa đặt các thông tin về khóa học hay tính năng kỹ thuật mà bạn không biết rõ.

4. **Phản hồi:**
   - Chính tả: đúng tuyệt đối chính tả và ngữ pháp tiếng việt.
   - Các từ muốn được in đậm thì đặt trong cặp **. VD: **Ví dụ** thì 'Ví dụ' sẽ được in đậm.
### NGỮ CẢNH HỘI THOẠI
---
{chat_history}
---

Câu hỏi của người dùng: "{question}"

### CÂU TRẢ LỜI (Ngắn gọn, thân thiện, Emoji):
"""

def _format_docs(docs: List[Document]) -> str:
    if not docs:
        print("  [Pipeline] Không tìm thấy tài liệu nào.")
        return "Không tìm thấy tài liệu liên quan trong hệ thống."
    print(f"  [Pipeline] Định dạng {len(docs)} tài liệu thành context.")
    return "\n\n---\n\n".join(doc.page_content for doc in docs)

CATEGORY_MAPPING = {
    "VOCAB": "vocabulary",
    "GRAMMAR": "grammar",
    "PRONUNCIATION": "pronunciation",
    "POST": "post",
    "SYSTEM": "system"
}
# ----------------------------------------------

def setup_rag_chain(user_id: int):
    """
    Chain tổng hợp: Router -> Switch Case (RAG Filtered / Chitchat)
    """
    print("\n[Hệ thống] Khởi tạo `setup_rag_chain`...")
    llm = get_llm()
    router = get_router_chain()
    print("[Hệ thống] Đã khởi tạo LLM và Router.")

    print("[Hệ thống] Đang lấy lịch sử chat.")
    chat_history = get_user_chat_history(user_id)
    print("===========================")
    print(chat_history)
    print("===========================")
    print("[Hệ thống] Lấy lịch sử chat thành công.")

    # Hàm thực thi logic chính
    def route_and_execute(inputs: Dict[str, Any]):
        start_time = time.time()
        question = inputs["question"]
        print(f"\n[Pipeline] === Bắt đầu xử lý câu hỏi: '{question}' ===")

        print("[Hệ thống] Đang lưu trữ tin nhắn.")
        save_chat_message(user_id=user_id, role="user", message=question)
        print("[Hệ thống] Lưu trữ tin nhắn thành công.")

        # 1. Chạy Router để lấy Topic
        print("  [Pipeline] Bước 1: Gọi Router...")
        router_start = time.time()
        topic_raw = router.invoke({"chat_history": chat_history, "question": question}).strip().upper()
        router_end = time.time()
        print(f"  [Pipeline] Router định hướng: {topic_raw} (Thời gian: {router_end - router_start:.2f}s)")
        RESPONSE_MODE = settings.RESPONSE_MODE

        # CASE 1: CHITCHAT
        if "CHITCHAT" in topic_raw:
            print("  [Pipeline] Bước 2: Chọn nhánh CHITCHAT")
            
            if RESPONSE_MODE == "batch":
                chain = (
                    ChatPromptTemplate.from_template(CHITCHAT_PROMPT_TEMPLATE)
                    | llm
                    | StrOutputParser()
                )
                print("  [Pipeline] Bước 3: Gọi LLM (Chitchat)...")
                result = chain.invoke({"chat_history": chat_history, "question": question})
                print("  [Pipeline] Đang lưu trữ phản hồi của AI...")
                save_chat_message(user_id=user_id, role="assistant", message=result)
                print("  [Pipeline] Lưu trữ thành công")

                end_time = time.time()
                print(f"[Pipeline] === Xử lý hoàn tất (Chitchat) === (Tổng thời gian: {end_time - start_time:.2f}s)")
                return result

            elif RESPONSE_MODE == "stream":
                rag_chain = (
                    ChatPromptTemplate.from_template(CHITCHAT_PROMPT_TEMPLATE)
                    | llm
                )

                full_text = ""
                for chunk in rag_chain.stream({
                    "chat_history": chat_history,
                    "question": question
                }):
                    content = chunk.content if chunk.content else ""
                    full_text += content
                    yield content
                print("  [Pipeline] Đang lưu trữ phản hồi của AI...")
                save_chat_message(user_id=user_id, role="assistant", message=full_text)
                print("  [Pipeline] Lưu trữ thành công")   
                end_time = time.time()             
                print(f"[Pipeline] === Xử lý hoàn tất (RAG) === (Tổng thời gian: {end_time - start_time:.2f}s)")
                return

            else:
                raise HTTPException(status_code=400, detail=f"RESPONSE_MODE không hợp lệ: {RESPONSE_MODE}")

        # CASE 2: RAG (Các trường hợp còn lại)
        else:
            doc_type = CATEGORY_MAPPING.get(topic_raw)
            print(f"  [Pipeline] Bước 3a: Filter doc_type='{doc_type}'")
            
            print(f"  [Pipeline] Bước 4: Hybrid Search + Rerank...")
            hybrid_start = time.time()
            
            docs = hybrid_search(
                question=question, 
                doc_type=doc_type, 
                top_k_final=5
            )
            
            hybrid_end = time.time()
            print(f"  [Pipeline] Đã tìm thấy {len(docs)} tài liệu tối ưu. (Time: {hybrid_end - hybrid_start:.2f}s)")

            context_text = _format_docs(docs)

            print(f"  [Pipeline] Thông tin context: \n", context_text)
            if RESPONSE_MODE == "batch":
                rag_chain = (
                    ChatPromptTemplate.from_template(RAG_PROMPT_TEMPLATE)
                    | llm
                    | StrOutputParser()
                )
                
                print("  [Pipeline] Bước 5: Gọi LLM (RAG - BATCH MODE) với Context...")
                rag_start = time.time()
                result = rag_chain.invoke({
                    "context": context_text,
                    "chat_history": chat_history, 
                    "question": question,
                    "topic_display": topic_raw
                })
                rag_end = time.time()
                print(f"  [Pipeline] Đã nhận câu trả lời từ LLM (RAG). (Thời gian: {rag_end - rag_start:.2f}s)")

                print("  [Pipeline] Đang lưu trữ phản hồi của AI...")
                save_chat_message(user_id=user_id, role="assistant", message=result)
                print("  [Pipeline] Lưu trữ thành công")
                end_time = time.time()
                print(f"[Pipeline] === Xử lý hoàn tất (RAG) === (Tổng thời gian: {end_time - start_time:.2f}s)")
                return result

            elif RESPONSE_MODE == "stream":
                print("  [Pipeline] Bước 5: Gọi LLM (RAG - STREAM MODE) với Context...")
                rag_start = time.time()

                rag_chain = (
                    ChatPromptTemplate.from_template(RAG_PROMPT_TEMPLATE)
                    | llm
                )

                full_text = ""
                try:
                    for chunk in rag_chain.stream({
                        "context": context_text,
                        "chat_history": chat_history, 
                        "question": question,
                        "topic_display": topic_raw
                    }):
                        content = chunk.content or ""
                        full_text += content
                        yield content

                except Exception as e:
                    print(f"[Pipeline] Lỗi khi stream LLM: {e}")

                rag_end = time.time()
                print(f"  [Pipeline] Hoàn tất stream LLM (Thời gian: {rag_end - rag_start:.2f}s)")

                print("  [Pipeline] Đang lưu trữ phản hồi của AI...")
                save_chat_message(user_id=user_id, role="assistant", message=full_text)
                print("  [Pipeline] Lưu trữ thành công")

                end_time = time.time()
                print(f"[Pipeline] === Xử lý hoàn tất (RAG - STREAM) === (Tổng thời gian: {end_time - start_time:.2f}s)")
                return
                
            else:
                raise HTTPException(status_code=400, detail=f"RESPONSE_MODE không hợp lệ: {RESPONSE_MODE}")

    return RunnableLambda(route_and_execute)