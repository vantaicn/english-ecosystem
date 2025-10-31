-- V3__Seed_Learning_Histories.sql
-- File này chèn dữ liệu mẫu vào các bảng lịch sử học tập
-- cho 3 người dùng (ID: 2, 4, 6) với khoảng 20 bản ghi mỗi người mỗi bảng.

-- Chèn 60 bản ghi vào Lịch sử học Từ vựng
INSERT INTO learn_vocabulary_histories (learner_id, learned_at, review_at, status, vocabulary_id)
WITH data AS (
    SELECT
        u.learner_id,
        -- Giả lập thời gian học trong 30 ngày qua
        (NOW() - (RANDOM() * 30 + 1) * '1 day'::interval) AS generated_learned_at,
        -- ID từ vựng ngẫu nhiên từ 1 đến 100
        (1 + FLOOR(RANDOM() * 100))::integer AS generated_vocab_id,
        -- Trạng thái ngẫu nhiên
        (ARRAY['COMPLETED', 'REVIEWING', 'LEARNED'])[1 + FLOOR(RANDOM() * 3)] AS generated_status
FROM
    generate_series(1, 20) s, -- Tạo 20 bản ghi
    (VALUES (2), (4), (6)) u(learner_id) -- Cho mỗi user
    )
SELECT
    learner_id,
    generated_learned_at,
    -- Nếu trạng thái là 'REVIEWING', đặt ngày ôn tập sau 1-7 ngày
    CASE
        WHEN generated_status = 'REVIEWING' THEN (generated_learned_at + (RANDOM() * 7 + 1) * '1 day'::interval)
        ELSE NULL
        END AS review_at,
    generated_status,
    generated_vocab_id
FROM data;

-- Chèn 60 bản ghi vào Lịch sử học Ngữ pháp
INSERT INTO learn_grammar_histories (learner_id, learned_at, review_at, status, grammar_id)
WITH data AS (
    SELECT
        u.learner_id,
        (NOW() - (RANDOM() * 30 + 1) * '1 day'::interval) AS generated_learned_at,
        -- ID ngữ pháp ngẫu nhiên từ 1 đến 60
        (1 + FLOOR(RANDOM() * 60))::integer AS generated_grammar_id,
        (ARRAY['COMPLETED', 'LEARNED'])[1 + FLOOR(RANDOM() * 2)] AS generated_status
FROM
    generate_series(1, 20) s,
    (VALUES (2), (4), (6)) u(learner_id)
    )
SELECT
    learner_id,
    generated_learned_at,
    -- Đôi khi đặt lịch ôn tập (30% cơ hội)
    CASE
        WHEN RANDOM() > 0.7 THEN (generated_learned_at + (RANDOM() * 7 + 1) * '1 day'::interval)
        ELSE NULL
        END AS review_at,
    generated_status,
    generated_grammar_id
FROM data;

-- Chèn 60 bản ghi vào Lịch sử học Phát âm
INSERT INTO learn_pronunciation_histories (learner_id, learned_at, review_at, status, pronunciation_id)
WITH data AS (
    SELECT
        u.learner_id,
        (NOW() - (RANDOM() * 30 + 1) * '1 day'::interval) AS generated_learned_at,
        -- ID phát âm ngẫu nhiên từ 1 đến 44
        (1 + FLOOR(RANDOM() * 44))::integer AS generated_pronunciation_id,
        (ARRAY['COMPLETED', 'PRACTICING'])[1 + FLOOR(RANDOM() * 2)] AS generated_status
FROM
    generate_series(1, 20) s,
    (VALUES (2), (4), (6)) u(learner_id)
    )
SELECT
    learner_id,
    generated_learned_at,
    -- Nếu đang 'PRACTICING', đặt lịch ôn tập sau 1-3 ngày
    CASE
        WHEN generated_status = 'PRACTICING' THEN (generated_learned_at + (RANDOM() * 3 + 1) * '1 day'::interval)
        ELSE NULL
        END AS review_at,
    generated_status,
    generated_pronunciation_id
FROM data;