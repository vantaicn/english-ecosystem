# Hướng dẫn Cài đặt và Chạy Project

Tài liệu này mô tả các bước cài đặt môi trường, chuẩn bị dữ liệu và chạy chatbot.

------------------------------------------------------------------------

## 1. Cài đặt môi trường

### Bước 1: Tạo và kích hoạt môi trường ảo

Nên sử dụng môi trường ảo (virtual environment) để quản lý các thư viện của project.

``` bash
# Tạo môi trường ảo tên "venv"
python -m venv venv
```

**Kích hoạt môi trường:**

**Windows (cmd):**

``` bash
.\venv\Scripts\activate
```

**macOS / Linux (bash):**

``` bash
source venv/bin/activate
```

> Sau khi kích hoạt, bạn sẽ thấy tiền tố **(venv)** ở đầu dòng lệnh.

------------------------------------------------------------------------

### Bước 2: Cập nhật Pip

``` bash
python -m pip install --upgrade pip
```

------------------------------------------------------------------------

### Bước 3: Cài đặt thư viện

Cài đặt tất cả thư viện trong `requirements.txt`:

``` bash
pip install -r requirements.txt
```

------------------------------------------------------------------------

## 2. Cấu hình

### Bước 1: Tạo file `.env`

Một số cấu hình quan trọng (API key, DB connection, ...) được lưu trong file `.env`.

Tạo file `.env` từ template:

**Windows:**

``` bash
copy .env.sample .env
```

**macOS / Linux:**

``` bash
cp .env.sample .env
```

**Sau đó chỉnh sửa giá trị:**

``` env
GEMINI_API_KEY=
```

------------------------------------------------------------------------

## 3. Chạy ứng dụng

### Bước 1: Chuẩn bị dữ liệu

``` bash
python scripts/ingest_data.py
```

------------------------------------------------------------------------

### Bước 2: Khởi động server FastAPI

``` bash
uvicorn app.main:app --reload
```

Server chạy tại:

**http://localhost:8000**

------------------------------------------------------------------------

### Bước 3: Mở bản Demo giao diện

Mở file:

    template/chat_test.html

Có thể mở bằng:

-   Nhấp đúp file\
-   Hoặc dùng extension **Live Server** trong VS Code

------------------------------------------------------------------------
