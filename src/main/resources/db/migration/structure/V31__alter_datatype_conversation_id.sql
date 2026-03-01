BEGIN;
-- 1. Thêm cột UUID tạm thời vào cả 2 bảng
ALTER TABLE conversation ADD COLUMN new_id UUID;
ALTER TABLE chat_histories ADD COLUMN new_conversation_id UUID;

-- 2. Xóa các Constraint cũ (Khóa ngoại và Khóa chính)
ALTER TABLE chat_histories DROP CONSTRAINT chat_histories_conversation_id_fkey;
ALTER TABLE conversation DROP CONSTRAINT conversation_pkey;

-- 3. Xóa cột INTEGER cũ đi
ALTER TABLE chat_histories DROP COLUMN conversation_id;
ALTER TABLE conversation DROP COLUMN id;

-- 4. Đổi tên cột UUID tạm thành tên cột chính thức
ALTER TABLE conversation RENAME COLUMN new_id TO id;
ALTER TABLE chat_histories RENAME COLUMN new_conversation_id TO conversation_id;

-- 5. Thiết lập NOT NULL và thiết lập lại các Constraint (PK, FK) cho cột mới
ALTER TABLE conversation ALTER COLUMN id SET NOT NULL;
ALTER TABLE conversation ADD PRIMARY KEY (id);

ALTER TABLE chat_histories ALTER COLUMN conversation_id SET NOT NULL;
ALTER TABLE chat_histories ADD CONSTRAINT chat_histories_conversation_id_fkey
    FOREIGN KEY (conversation_id) REFERENCES conversation (id);

COMMIT;