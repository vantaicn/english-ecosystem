-- =========================
-- 1. Lịch sử học Từ vựng
-- =========================
INSERT INTO learn_vocabulary_histories (learner_id, learned_at, next_review_at, vocabulary_id)
WITH data AS (
    SELECT
        u.learner_id,
        -- Giả lập thời gian học trong 30 ngày qua
        (NOW() - (RANDOM() * 30 + 1) * '1 day'::interval) AS generated_learned_at,
        -- ID từ vựng ngẫu nhiên từ 1 đến 100
        (1 + FLOOR(RANDOM() * 100))::integer AS generated_vocab_id
    FROM
        generate_series(1, 20) s, -- Tạo 20 bản ghi
        (VALUES (2), (4), (6)) u(learner_id) -- Cho mỗi user
)
SELECT
    learner_id,
    generated_learned_at,
    -- Ngẫu nhiên 50% có ngày ôn tập
    CASE
        WHEN RANDOM() > 0.5 THEN (generated_learned_at + (RANDOM() * 7 + 1) * '1 day'::interval)
        ELSE NULL
        END AS next_review_at,
    generated_vocab_id
FROM data;

-- =========================
-- 2. Lịch sử học Ngữ pháp
-- =========================
INSERT INTO learn_grammar_histories (learner_id, learned_at, next_review_at, grammar_id)
WITH data AS (
    SELECT
        u.learner_id,
        (NOW() - (RANDOM() * 30 + 1) * '1 day'::interval) AS generated_learned_at,
        -- ID ngữ pháp ngẫu nhiên từ 1 đến 60
        (1 + FLOOR(RANDOM() * 60))::integer AS generated_grammar_id
    FROM
        generate_series(1, 20) s,
        (VALUES (2), (4), (6)) u(learner_id)
)
SELECT
    learner_id,
    generated_learned_at,
    -- Ngẫu nhiên 30% có ngày ôn tập
    CASE
        WHEN RANDOM() > 0.7 THEN (generated_learned_at + (RANDOM() * 7 + 1) * '1 day'::interval)
        ELSE NULL
        END AS next_review_at,
    generated_grammar_id
FROM data;

-- =========================
-- 3. Lịch sử học Phát âm
-- =========================
INSERT INTO learn_pronunciation_histories (learner_id, learned_at, next_review_at, pronunciation_id)
WITH data AS (
    SELECT
        u.learner_id,
        (NOW() - (RANDOM() * 30 + 1) * '1 day'::interval) AS generated_learned_at,
        -- ID phát âm ngẫu nhiên từ 1 đến 44
        (1 + FLOOR(RANDOM() * 44))::integer AS generated_pronunciation_id
    FROM
        generate_series(1, 20) s,
        (VALUES (2), (4), (6)) u(learner_id)
)
SELECT
    learner_id,
    generated_learned_at,
    -- Ngẫu nhiên 40% có ngày ôn tập
    CASE
        WHEN RANDOM() > 0.6 THEN (generated_learned_at + (RANDOM() * 3 + 1) * '1 day'::interval)
        ELSE NULL
        END AS next_review_at,
    generated_pronunciation_id
FROM data;
