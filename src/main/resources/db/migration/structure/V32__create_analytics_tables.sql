-- ================================================================================= --
-- Table for storing AI analysis history
-- ================================================================================= --

CREATE TABLE IF NOT EXISTS user_ai_analyses (
    id            INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_id       INTEGER NOT NULL,
    exam_type     test_label_t DEFAULT 'VSTEP',
    from_date     TIMESTAMP,
    to_date       TIMESTAMP,
    input_data    JSONB NOT NULL,
    ai_response   JSONB NOT NULL,
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_ai_analyses_users FOREIGN KEY (user_id) REFERENCES users (id)
);
COMMENT ON TABLE user_ai_analyses IS 'Lưu trữ lịch sử phân tích AI cho người dùng.';
COMMENT ON COLUMN user_ai_analyses.id IS 'ID định danh duy nhất.';
COMMENT ON COLUMN user_ai_analyses.user_id IS 'ID người dùng.';
COMMENT ON COLUMN user_ai_analyses.input_data IS 'Snapshot dữ liệu thống kê gửi cho AI.';
COMMENT ON COLUMN user_ai_analyses.ai_response IS 'Phản hồi đầy đủ từ AI (lời khuyên, lộ trình,...).';
COMMENT ON COLUMN user_ai_analyses.created_at IS 'Thời điểm phân tích.';

CREATE INDEX IF NOT EXISTS idx_user_ai_analyses_user_id ON user_ai_analyses(user_id);
