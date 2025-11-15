from fastapi import APIRouter, Depends, Header, HTTPException
from fastapi.responses import StreamingResponse
from app.schemas.chat import ChatRequest, ChatResponse
from app.rag_core.pipeline import setup_rag_chain
from app.core.config import settings
from app.db.loader import get_user_chat_history

router = APIRouter()

# ---- HỆ THỐNG AUTH GIẢ LẬP ----
# Dùng X-User-Id header để giả lập.
def get_current_user_id(x_user_id: int = Header(...)) -> int:
    if not x_user_id:
        raise HTTPException(status_code=401, detail="Chưa xác thực người dùng (Thiếu X-User-Id)")
    return x_user_id
# ---------------------------------

@router.post("/chat", response_model=ChatResponse)
async def handle_chat(
    request: ChatRequest,
    user_id: int = Depends(get_current_user_id)
):
    """
    API Chat hỗ trợ cả 2 chế độ:
    - batch: trả về toàn bộ câu trả lời sau khi model hoàn thành
    - stream: stream từng phần kết quả ra frontend
    """
    RESPONSE_MODE = settings.RESPONSE_MODE

    try:
        pipeline = setup_rag_chain(user_id)
        question = request.question

        if RESPONSE_MODE == "batch":
            print("[API] Bắt đầu chế độ batch...")
            answer = pipeline.invoke({"question": question})
            return ChatResponse(answer=answer)

        elif RESPONSE_MODE == "stream":
            print("[API] Bắt đầu chế độ stream...")

            def generate():
                try:
                    # Stream từng chunk từ pipeline
                    for chunk in pipeline.stream({"question": question}):
                        if hasattr(chunk, "content"):
                            text = chunk.content or ""
                        else:
                            text = str(chunk)
                        # Gửi theo chuẩn SSE
                        yield f"data: {text}\n\n"
                except Exception as e:
                    print(f"[API] Lỗi khi stream: {e}")
                    yield f"data: [ERROR] {str(e)}\n\n"

                yield "data: [DONE]\n\n"

            return StreamingResponse(generate(), media_type="text/event-stream")

        else:
            raise HTTPException(status_code=400, detail=f"RESPONSE_MODE không hợp lệ: {RESPONSE_MODE}")

    except Exception as e:
        print(f"Lỗi RAG pipeline: {e}")
        raise HTTPException(status_code=500, detail=f"Lỗi máy chủ RAG: {e}")


@router.get("/chat/history")
async def get_chat_history(
    user_id: int = Depends(get_current_user_id),
    limit: int = 10
):
    """
    API trả về lịch sử chat của người dùng (nếu có)
    """
    try:
        history = get_user_chat_history(user_id=user_id, limit=limit)
        if not history:
            return {"history": []}

        # Format thành list để frontend dễ render
        return {"history": history}

    except Exception as e:
        print(f"[API] Lỗi khi lấy lịch sử chat: {e}")
        raise HTTPException(status_code=500, detail=f"Lỗi tải lịch sử chat: {e}")