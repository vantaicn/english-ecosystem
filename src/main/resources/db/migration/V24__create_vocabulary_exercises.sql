-- ================================================================================= --
-- CREATE VOCABULARY EXERCISES TABLES
-- Tạo bảng bài tập từ vựng với 3 loại: viết lại từ, nối cột, trắc nghiệm
-- ================================================================================= --

-- Tạo enum type cho loại bài tập từ vựng
DO
$$
    BEGIN
        IF NOT EXISTS(SELECT 1 FROM pg_type WHERE typname = 'vocabulary_exercise_type_t') THEN 
            CREATE TYPE vocabulary_exercise_type_t AS ENUM ('REWRITE_WORD', 'MATCH_COLUMNS', 'MULTIPLE_CHOICE');
        END IF;
    END
$$;

-- Bảng bài tập từ vựng
CREATE TABLE IF NOT EXISTS vocabulary_exercises
(
    id            INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    question      TEXT NOT NULL,
    answer        TEXT NOT NULL,
    options       TEXT, -- JSON string cho MULTIPLE_CHOICE và MATCH_COLUMNS, NULL cho REWRITE_WORD
    explanation   TEXT,
    level         exercise_level_t,
    question_type vocabulary_exercise_type_t NOT NULL,
    topic_id      INTEGER,
    vocabulary_id INTEGER, -- Optional: liên kết với từ vựng cụ thể
    CONSTRAINT fk_vocabulary_exercises_topics FOREIGN KEY (topic_id) REFERENCES topics (id),
    CONSTRAINT fk_vocabulary_exercises_vocabularies FOREIGN KEY (vocabulary_id) REFERENCES vocabularies (id)
);
COMMENT ON TABLE vocabulary_exercises IS 'Lưu trữ các bài tập từ vựng với 3 loại: viết lại từ, nối cột, trắc nghiệm.';
COMMENT ON COLUMN vocabulary_exercises.id IS 'ID định danh duy nhất cho mỗi bài tập từ vựng.';
COMMENT ON COLUMN vocabulary_exercises.question IS 'Nội dung câu hỏi. Với MATCH_COLUMNS: JSON chứa cột trái. Với MULTIPLE_CHOICE: câu hỏi. Với REWRITE_WORD: câu hỏi tiếng Việt (ví dụ: "Từ tiếng Anh của từ vui vẻ là gì?").';
COMMENT ON COLUMN vocabulary_exercises.answer IS 'Đáp án đúng. Với MATCH_COLUMNS: JSON mapping. Với MULTIPLE_CHOICE: A/B/C/D. Với REWRITE_WORD: từ tiếng Anh (ví dụ: "happy").';
COMMENT ON COLUMN vocabulary_exercises.options IS 'Các lựa chọn. Với MULTIPLE_CHOICE: JSON array ["option1", "option2", "option3", "option4"]. Với MATCH_COLUMNS: JSON array cột phải. NULL cho REWRITE_WORD.';
COMMENT ON COLUMN vocabulary_exercises.explanation IS 'Giải thích chi tiết cho đáp án.';
COMMENT ON COLUMN vocabulary_exercises.level IS 'Cấp độ câu hỏi (EASY - A1,A2, MEDIUM - B1,B2, HARD - C1, C2).';
COMMENT ON COLUMN vocabulary_exercises.question_type IS 'Loại câu hỏi: REWRITE_WORD (viết lại từ), MATCH_COLUMNS (nối cột), MULTIPLE_CHOICE (trắc nghiệm).';
COMMENT ON COLUMN vocabulary_exercises.topic_id IS 'Khóa ngoại tham chiếu đến chủ đề liên quan.';
COMMENT ON COLUMN vocabulary_exercises.vocabulary_id IS 'Khóa ngoại tham chiếu đến từ vựng liên quan (optional).';

-- Lịch sử làm bài tập từ vựng
CREATE TABLE IF NOT EXISTS vocabulary_exercise_histories
(
    id                    INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    learner_id            INTEGER NOT NULL,
    learned_at            TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_answer           TEXT, -- Lưu đáp án của người dùng (có thể là JSON cho MATCH_COLUMNS)
    vocabulary_exercise_id INTEGER NOT NULL,
    CONSTRAINT fk_vocabulary_ex_histories_users FOREIGN KEY (learner_id) REFERENCES users (id),
    CONSTRAINT fk_vocabulary_ex_histories_exercise FOREIGN KEY (vocabulary_exercise_id) REFERENCES vocabulary_exercises (id)
);
COMMENT ON TABLE vocabulary_exercise_histories IS 'Lưu lại lịch sử làm bài tập từ vựng của người dùng.';
COMMENT ON COLUMN vocabulary_exercise_histories.id IS 'ID định danh duy nhất cho mỗi lượt làm bài.';
COMMENT ON COLUMN vocabulary_exercise_histories.learner_id IS 'ID của người làm bài.';
COMMENT ON COLUMN vocabulary_exercise_histories.learned_at IS 'Thời điểm làm bài.';
COMMENT ON COLUMN vocabulary_exercise_histories.user_answer IS 'Đáp án của người dùng. Với MATCH_COLUMNS: JSON mapping. Với MULTIPLE_CHOICE: A/B/C/D. Với REWRITE_WORD: từ người dùng viết.';
COMMENT ON COLUMN vocabulary_exercise_histories.vocabulary_exercise_id IS 'ID khóa ngoại tới câu hỏi bài tập từ vựng.';

-- Tạo index để tối ưu truy vấn
CREATE INDEX IF NOT EXISTS idx_vocabulary_exercises_topic_id ON vocabulary_exercises (topic_id);
CREATE INDEX IF NOT EXISTS idx_vocabulary_exercises_vocabulary_id ON vocabulary_exercises (vocabulary_id);
CREATE INDEX IF NOT EXISTS idx_vocabulary_exercises_question_type ON vocabulary_exercises (question_type);
CREATE INDEX IF NOT EXISTS idx_vocabulary_exercises_level ON vocabulary_exercises (level);
CREATE INDEX IF NOT EXISTS idx_vocabulary_exercise_histories_learner_id ON vocabulary_exercise_histories (learner_id);
CREATE INDEX IF NOT EXISTS idx_vocabulary_exercise_histories_exercise_id ON vocabulary_exercise_histories (vocabulary_exercise_id);
CREATE INDEX IF NOT EXISTS idx_vocabulary_exercise_histories_learner_exercise ON vocabulary_exercise_histories (learner_id, vocabulary_exercise_id);

-- ================================================================================= --
-- INSERT SAMPLE DATA
-- Thêm dữ liệu mẫu cho bài tập từ vựng
-- ================================================================================= --

DO
$$
    DECLARE
        topic_education_id INTEGER;
        topic_food_id INTEGER;
        vocab_happy_id INTEGER;
        vocab_school_id INTEGER;
        vocab_delicious_id INTEGER;
    BEGIN
        -- Lấy topic IDs từ các topic có sẵn
        SELECT id INTO topic_education_id FROM topics WHERE name = 'EDUCATION - GIÁO DỤC' AND type = 'VOCABULARY' LIMIT 1;
        SELECT id INTO topic_food_id FROM topics WHERE name = 'FOOD AND COOKING - THỰC PHẨM VÀ NẤU ĂN' AND type = 'VOCABULARY' LIMIT 1;
        
        -- Lấy vocabulary IDs từ các từ vựng có sẵn
        SELECT id INTO vocab_happy_id FROM vocabularies WHERE word = 'Happy' LIMIT 1;
        SELECT id INTO vocab_school_id FROM vocabularies WHERE word = 'School' LIMIT 1;
        SELECT id INTO vocab_delicious_id FROM vocabularies WHERE word = 'Delicious' LIMIT 1;
        
        -- Nếu không tìm thấy topic, tạo topic mẫu
        IF topic_education_id IS NULL THEN
            INSERT INTO topics (name, type) VALUES ('EDUCATION - GIÁO DỤC', 'VOCABULARY') RETURNING id INTO topic_education_id;
        END IF;
        
        IF topic_food_id IS NULL THEN
            INSERT INTO topics (name, type) VALUES ('FOOD AND COOKING - THỰC PHẨM VÀ NẤU ĂN', 'VOCABULARY') RETURNING id INTO topic_food_id;
        END IF;
        
        -- ================================================================================= --
        -- REWRITE_WORD: Câu hỏi tiếng Việt, viết từ tiếng Anh
        -- ================================================================================= --
        INSERT INTO vocabulary_exercises (question, answer, options, explanation, level, question_type, topic_id, vocabulary_id)
        VALUES
            ('Từ tiếng Anh của "vui vẻ" là gì?', 'happy', NULL, 'Happy có nghĩa là vui vẻ, hạnh phúc trong tiếng Anh.', 'EASY', 'REWRITE_WORD', topic_education_id, vocab_happy_id),
            ('Viết từ tiếng Anh của "trường học".', 'school', NULL, 'School là từ tiếng Anh của trường học.', 'EASY', 'REWRITE_WORD', topic_education_id, vocab_school_id),
            ('Từ tiếng Anh của "ngon" là gì?', 'delicious', NULL, 'Delicious có nghĩa là ngon, thơm ngon trong tiếng Anh.', 'EASY', 'REWRITE_WORD', topic_food_id, vocab_delicious_id),
            ('Viết từ tiếng Anh của "học sinh".', 'student', NULL, 'Student là từ tiếng Anh của học sinh.', 'EASY', 'REWRITE_WORD', topic_education_id, NULL),
            ('Từ tiếng Anh của "giáo viên" là gì?', 'teacher', NULL, 'Teacher là từ tiếng Anh của giáo viên.', 'EASY', 'REWRITE_WORD', topic_education_id, NULL),
            ('Viết từ tiếng Anh của "sách".', 'book', NULL, 'Book là từ tiếng Anh của sách.', 'EASY', 'REWRITE_WORD', topic_education_id, NULL),
            ('Từ tiếng Anh của "bữa sáng" là gì?', 'breakfast', NULL, 'Breakfast là từ tiếng Anh của bữa sáng.', 'MEDIUM', 'REWRITE_WORD', topic_food_id, NULL),
            ('Viết từ tiếng Anh của "nấu ăn".', 'cooking', NULL, 'Cooking là từ tiếng Anh của nấu ăn.', 'MEDIUM', 'REWRITE_WORD', topic_food_id, NULL);
        
        -- ================================================================================= --
        -- MATCH_COLUMNS: Nối cột (từ tiếng Anh với nghĩa tiếng Việt)
        -- ================================================================================= --
        INSERT INTO vocabulary_exercises (question, answer, options, explanation, level, question_type, topic_id, vocabulary_id)
        VALUES
            (
                '["happy", "sad", "angry", "excited"]',
                '{"happy": "vui vẻ", "sad": "buồn", "angry": "tức giận", "excited": "hào hứng"}',
                '["vui vẻ", "buồn", "tức giận", "hào hứng", "sợ hãi"]',
                'Nối các từ tiếng Anh với nghĩa tiếng Việt tương ứng.',
                'EASY',
                'MATCH_COLUMNS',
                topic_education_id,
                NULL
            ),
            (
                '["school", "teacher", "student", "book"]',
                '{"school": "trường học", "teacher": "giáo viên", "student": "học sinh", "book": "sách"}',
                '["trường học", "giáo viên", "học sinh", "sách", "bút"]',
                'Nối các từ vựng về giáo dục với nghĩa tiếng Việt.',
                'EASY',
                'MATCH_COLUMNS',
                topic_education_id,
                NULL
            ),
            (
                '["delicious", "breakfast", "lunch", "dinner"]',
                '{"delicious": "ngon", "breakfast": "bữa sáng", "lunch": "bữa trưa", "dinner": "bữa tối"}',
                '["ngon", "bữa sáng", "bữa trưa", "bữa tối", "đồ ăn"]',
                'Nối các từ vựng về đồ ăn với nghĩa tiếng Việt.',
                'MEDIUM',
                'MATCH_COLUMNS',
                topic_food_id,
                NULL
            );
        
        -- ================================================================================= --
        -- MULTIPLE_CHOICE: Trắc nghiệm
        -- ================================================================================= --
        INSERT INTO vocabulary_exercises (question, answer, options, explanation, level, question_type, topic_id, vocabulary_id)
        VALUES
            (
                'What is the meaning of "happy" in Vietnamese?',
                'A',
                '["vui vẻ", "buồn", "tức giận", "sợ hãi"]',
                'Happy có nghĩa là vui vẻ trong tiếng Việt.',
                'EASY',
                'MULTIPLE_CHOICE',
                topic_education_id,
                vocab_happy_id
            ),
            (
                'Choose the correct English word for "trường học":',
                'B',
                '["teacher", "school", "student", "book"]',
                'School là từ tiếng Anh của trường học.',
                'EASY',
                'MULTIPLE_CHOICE',
                topic_education_id,
                vocab_school_id
            ),
            (
                'What does "delicious" mean?',
                'A',
                '["ngon", "dở", "nóng", "lạnh"]',
                'Delicious có nghĩa là ngon, thơm ngon.',
                'EASY',
                'MULTIPLE_CHOICE',
                topic_food_id,
                vocab_delicious_id
            ),
            (
                'Which word means "học sinh" in English?',
                'C',
                '["teacher", "school", "student", "classroom"]',
                'Student là từ tiếng Anh của học sinh.',
                'EASY',
                'MULTIPLE_CHOICE',
                topic_education_id,
                NULL
            ),
            (
                'What is the English word for "giáo viên"?',
                'A',
                '["teacher", "student", "school", "book"]',
                'Teacher là từ tiếng Anh của giáo viên.',
                'EASY',
                'MULTIPLE_CHOICE',
                topic_education_id,
                NULL
            ),
            (
                'Choose the correct meaning of "breakfast":',
                'B',
                '["bữa trưa", "bữa sáng", "bữa tối", "đồ ăn"]',
                'Breakfast có nghĩa là bữa sáng trong tiếng Việt.',
                'MEDIUM',
                'MULTIPLE_CHOICE',
                topic_food_id,
                NULL
            ),
            (
                'What does "cooking" mean in Vietnamese?',
                'C',
                '["ăn", "uống", "nấu ăn", "mua"]',
                'Cooking có nghĩa là nấu ăn trong tiếng Việt.',
                'MEDIUM',
                'MULTIPLE_CHOICE',
                topic_food_id,
                NULL
            );
    END
$$;
