-- ============================================================
-- V35: Sync feature_list PLUS entries with ai_features_config
-- ============================================================

-- 1. Delete outdated PLUS features that no longer exist in ai_features_config
DELETE FROM feature_list WHERE code IN (
    'AI_GEN_EXAMPLE_KNOWLEDGE',
    'AI_GEN_GRAMMAR_EX',
    'AI_PRONUNCIATION_DEEP',
    'AI_GEN_PRONUNCIATION_EX',
    'AI_GEN_LISTENING_EX',
    'SUGGEST_WRITING',
    'SUGGEST_IMPROVE_RESULT',
    'STRUCTURE_CHECKER'
);

-- 2. Update existing PLUS features to clarify names (VSTEP prefix)
UPDATE feature_list
SET name = 'AI đánh giá VSTEP Writing',
    description = 'Sử dụng AI để đánh giá bài viết VSTEP, nhận xét lỗi ngữ pháp, dùng từ và đề xuất cách viết tốt hơn',
    updated_at = CURRENT_TIMESTAMP
WHERE code = 'AI_WRITING_EVAL';

UPDATE feature_list
SET name = 'AI đánh giá VSTEP Speaking',
    description = 'Sử dụng AI để đánh giá chi tiết bài nói VSTEP theo các tiêu chí chấm điểm',
    updated_at = CURRENT_TIMESTAMP
WHERE code = 'AI_SPEAKING_EVAL';

-- 3. Insert new PLUS features matching ai_features_config
INSERT INTO feature_list (code, group_code, name, description, role, is_plus, is_active) VALUES
('AI_FLYERS_WRITING_EVAL', 'EXAM_PREP', 'AI đánh giá Flyers Writing', 'Sử dụng AI để đánh giá bài viết Flyers, nhận xét và đề xuất cải thiện', 'USER', true, true),
('AI_FLYERS_SPEAKING_EVAL', 'EXAM_PREP', 'AI đánh giá Flyers Speaking', 'Sử dụng AI để đánh giá chi tiết bài nói Flyers theo các tiêu chí chấm điểm', 'USER', true, true),
('GRAMMAR_ANALYZE', 'SMART_TOOLS', 'AI phân tích ngữ pháp', 'Bôi đen đoạn văn để AI phân tích cấu trúc ngữ pháp chi tiết', 'USER', true, true),
('GRAMMAR_ENRICH', 'SMART_TOOLS', 'AI giải thích chi tiết và sinh thêm ví dụ cho bài học ngữ pháp', 'Sử dụng AI để giải thích chi tiết và sinh thêm ví dụ cho bài học ngữ pháp', 'USER', true, true),
('GRAMMAR_EXERCISE_EXPLAIN', 'SMART_TOOLS', 'AI giải thích bài tập ngữ pháp', 'Sử dụng AI để giải thích chi tiết đáp án bài tập ngữ pháp', 'USER', true, true),
('LEARNING_ANALYTICS', 'SMART_TOOLS', 'AI phân tích học tập', 'Sử dụng AI để phân tích kết quả học tập và đưa ra gợi ý cải thiện', 'USER', true, true);
