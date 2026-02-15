# Luồng thanh toán SePAY & cách test backend

## Luồng tổng quan

```
[User] → [Frontend] → [Backend của bạn] → [SePAY] → [User thanh toán] → [SePAY gọi lại Backend]
               1. Checkout                   2. POST form              3. IPN callback
```

### Bước 1: Checkout (Frontend → Backend của bạn)

- Frontend gọi: `POST /api/v1/payments/sepay/checkout` (kèm JWT), body `{ "definition_rule_code": "RECHARGE_VND_PACK_1" }`.
- Backend tạo bản ghi `payment_transactions` (status PENDING), trả về `postUrl` + `formParams`.

### Bước 2: Redirect sang SePAY (Frontend → SePAY)

- Frontend tạo form `method=POST`, `action=postUrl`, thêm các input từ `formParams`, rồi `form.submit()`.
- Trình duyệt **POST** sang SePAY (`https://pay-sandbox.sepay.vn/v1/checkout/init`).
- SePAY trả về **redirect** → user vào **trang thanh toán SePAY** (nhập thẻ, quét QR, v.v.).

Ở bước này **backend của bạn không tham gia**. Chỉ có trình duyệt và SePAY.

### Bước 3: User thanh toán trên SePAY

- User hoàn tất thanh toán (hoặc hủy / lỗi) trên trang SePAY.
- SePAY redirect user về `success_url` / `error_url` / `cancel_url` (frontend của bạn).

### Bước 4: SePAY gọi lại Backend (IPN) – đây là lúc “test backend”

- **Sau khi** thanh toán xong, **server SePAY** gửi request tới **backend của bạn**:
  - URL: `POST https://your-backend-domain/api/v1/payments/sepay/ipn`
  - Header: `X-Secret-Key: <ipn-secret-key>`
  - Body: JSON (notification_type, order với order_invoice_number = transactionReference, …).
- Backend của bạn:
  - Kiểm tra `X-Secret-Key`.
  - Tìm `payment_transactions` theo `order_invoice_number` (= transactionReference đã tạo lúc checkout).
  - Nếu `notification_type = ORDER_PAID`: cập nhật payment → SUCCESS, tạo `diamond_transactions`, cập nhật `users.diamond`.
  - Trả về HTTP 200 để SePAY biết đã nhận.

**“Test backend”** = đảm bảo đoạn xử lý IPN này chạy đúng (cộng kim cương, cập nhật trạng thái thanh toán).

---

## Test backend khi chạy local (localhost)

Server SePAY **không thể gọi** tới `http://localhost:8080`. Nên có 2 cách test:

### Cách 1: Expose local bằng ngrok (nhận IPN thật từ SePAY)

1. Chạy ngrok: `ngrok http 8080`.
2. Lấy URL dạng `https://abc123.ngrok.io`.
3. Trên trang merchant SePAY, cấu hình **IPN URL** = `https://abc123.ngrok.io/api/v1/payments/sepay/ipn`.
4. Test bình thường: checkout → POST form sang SePAY → thanh toán trên SePAY.
5. SePAY sẽ gọi `https://abc123.ngrok.io/api/v1/payments/sepay/ipn` → request tới máy bạn → backend xử lý IPN như production.

→ Cách này dùng để test **đúng** luồng IPN thật, không cần gọi tay.

### Cách 2: Giả lập IPN (gọi tay endpoint IPN)

Không dùng ngrok, vẫn test được logic backend:

1. Gọi checkout như bình thường, **lưu lại** `transactionReference` trong response.
2. Giả lập request IPN mà SePAY sẽ gửi: **bạn tự gọi** `POST http://localhost:8080/api/v1/payments/sepay/ipn` với:
   - Header: `X-Secret-Key: <SEPAY_IPN_SECRET_KEY trong .env>`
   - Body: JSON có `notification_type: "ORDER_PAID"` và `order.order_invoice_number` = **đúng** `transactionReference` vừa lưu.
3. Backend sẽ xử lý như khi SePAY gọi thật: update payment, tạo diamond_transaction, cập nhật user.

Ví dụ (curl, thay `INV_xxx` và secret key):

```bash
curl -X POST http://localhost:8080/api/v1/payments/sepay/ipn \
  -H "Content-Type: application/json" \
  -H "X-Secret-Key: YOUR_IPN_SECRET_KEY" \
  -d '{
    "timestamp": 1735123456,
    "notification_type": "ORDER_PAID",
    "order": {
      "order_invoice_number": "INV_1771137875249_8072df8a",
      "order_status": "CAPTURED",
      "order_amount": "10000.00"
    },
    "transaction": { "transaction_id": "test123", "transaction_status": "APPROVED" },
    "customer": { "customer_id": "11" }
  }'
```

Sau đó kiểm tra DB: `payment_transactions.status = SUCCESS`, có bản ghi mới trong `diamond_transactions`, `users.diamond` tăng.

---

## Tóm tắt

| Việc | Ai làm | Ghi chú |
|------|--------|--------|
| Trả về postUrl + formParams | Backend của bạn | Đã có sẵn (checkout API) |
| POST form sang SePAY | Frontend (trình duyệt) | Không test trên backend |
| Hiển trang thanh toán | SePAY | User thanh toán ở đây |
| Gửi IPN khi thanh toán xong | SePAY → Backend của bạn | **Đây là phần “test backend”** |
| Test IPN khi local | Bạn: dùng ngrok (IPN thật) hoặc curl (giả lập IPN) | Cả hai đều gọi đúng endpoint và logic backend |

“Post URL rồi ở backend test” = sau khi user đã POST form sang SePAY và thanh toán, **backend được test** thông qua việc **nhận và xử lý IPN** (thật bằng ngrok, hoặc giả lập bằng curl như trên).
