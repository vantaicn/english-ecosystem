-- ================================================================================= --
-- UPDATE VOCABULARY EXERCISES WITH VOCABULARY_ID
-- Xóa dữ liệu cũ và insert lại với vocabulary_id đầy đủ dựa vào bảng vocabularies
-- ================================================================================= --

-- Xóa dữ liệu cũ trong vocabulary_exercises
DELETE FROM vocabulary_exercise_histories;
DELETE FROM vocabulary_exercises;

-- Insert lại dữ liệu với vocabulary_id đầy đủ
DO
$$
    DECLARE
        topic_education_id INTEGER;
        topic_food_id INTEGER;
        topic_emotions_id INTEGER;
        vocab_happy_id INTEGER;
        vocab_school_id INTEGER;
        vocab_delicious_id INTEGER;
        vocab_student_id INTEGER;
        vocab_teacher_id INTEGER;
        vocab_book_id INTEGER;
        vocab_breakfast_id INTEGER;
        vocab_cooking_id INTEGER;
        vocab_sad_id INTEGER;
        vocab_angry_id INTEGER;
        vocab_excited_id INTEGER;
        vocab_lunch_id INTEGER;
        vocab_dinner_id INTEGER;
    BEGIN
        -- Lấy topic IDs từ các topic có sẵn
        SELECT id INTO topic_education_id FROM topics WHERE name = 'EDUCATION - GIÁO DỤC' AND type = 'VOCABULARY' LIMIT 1;
        SELECT id INTO topic_food_id FROM topics WHERE name = 'FOOD AND COOKING - THỰC PHẨM VÀ NẤU ĂN' AND type = 'VOCABULARY' LIMIT 1;
        SELECT id INTO topic_emotions_id FROM topics WHERE name = 'EMOTIONS AND FEELINGS - CẢM XÚC VÀ TÌNH CẢM' AND type = 'VOCABULARY' LIMIT 1;
        
        -- Lấy vocabulary IDs từ bảng vocabularies (case-insensitive search)
        SELECT id INTO vocab_happy_id FROM vocabularies WHERE LOWER(word) = 'happy' LIMIT 1;
        SELECT id INTO vocab_school_id FROM vocabularies WHERE LOWER(word) = 'school' LIMIT 1;
        SELECT id INTO vocab_delicious_id FROM vocabularies WHERE LOWER(word) = 'delicious' LIMIT 1;
        SELECT id INTO vocab_student_id FROM vocabularies WHERE LOWER(word) = 'student' LIMIT 1;
        SELECT id INTO vocab_teacher_id FROM vocabularies WHERE LOWER(word) = 'teacher' LIMIT 1;
        SELECT id INTO vocab_book_id FROM vocabularies WHERE LOWER(word) = 'book' LIMIT 1;
        SELECT id INTO vocab_breakfast_id FROM vocabularies WHERE LOWER(word) = 'breakfast' LIMIT 1;
        SELECT id INTO vocab_cooking_id FROM vocabularies WHERE LOWER(word) = 'cooking' LIMIT 1;
        SELECT id INTO vocab_sad_id FROM vocabularies WHERE LOWER(word) = 'sad' LIMIT 1;
        SELECT id INTO vocab_angry_id FROM vocabularies WHERE LOWER(word) = 'angry' LIMIT 1;
        SELECT id INTO vocab_excited_id FROM vocabularies WHERE LOWER(word) = 'excited' LIMIT 1;
        SELECT id INTO vocab_lunch_id FROM vocabularies WHERE LOWER(word) = 'lunch' LIMIT 1;
        SELECT id INTO vocab_dinner_id FROM vocabularies WHERE LOWER(word) = 'dinner' LIMIT 1;
        
        -- Nếu không tìm thấy topic, tạo topic mẫu
        IF topic_education_id IS NULL THEN
            INSERT INTO topics (name, type) VALUES ('EDUCATION - GIÁO DỤC', 'VOCABULARY') RETURNING id INTO topic_education_id;
        END IF;
        
        IF topic_food_id IS NULL THEN
            INSERT INTO topics (name, type) VALUES ('FOOD AND COOKING - THỰC PHẨM VÀ NẤU ĂN', 'VOCABULARY') RETURNING id INTO topic_food_id;
        END IF;
        
        IF topic_emotions_id IS NULL THEN
            INSERT INTO topics (name, type) VALUES ('EMOTIONS AND FEELINGS - CẢM XÚC VÀ TÌNH CẢM', 'VOCABULARY') RETURNING id INTO topic_emotions_id;
        END IF;
        
        -- ================================================================================= --
        -- REWRITE_WORD: Câu hỏi tiếng Việt, viết từ tiếng Anh
        -- ================================================================================= --
        INSERT INTO vocabulary_exercises (question, answer, options, explanation, level, question_type, topic_id, vocabulary_id)
        VALUES
            ('Từ tiếng Anh của "vui vẻ" là gì?', 'happy', NULL, 'Happy có nghĩa là vui vẻ, hạnh phúc trong tiếng Anh.', 'EASY', 'REWRITE_WORD', topic_education_id, vocab_happy_id),
            ('Viết từ tiếng Anh của "trường học".', 'school', NULL, 'School là từ tiếng Anh của trường học.', 'EASY', 'REWRITE_WORD', topic_education_id, vocab_school_id),
            ('Từ tiếng Anh của "ngon" là gì?', 'delicious', NULL, 'Delicious có nghĩa là ngon, thơm ngon trong tiếng Anh.', 'EASY', 'REWRITE_WORD', topic_food_id, vocab_delicious_id),
            ('Viết từ tiếng Anh của "học sinh".', 'student', NULL, 'Student là từ tiếng Anh của học sinh.', 'EASY', 'REWRITE_WORD', topic_education_id, vocab_student_id),
            ('Từ tiếng Anh của "giáo viên" là gì?', 'teacher', NULL, 'Teacher là từ tiếng Anh của giáo viên.', 'EASY', 'REWRITE_WORD', topic_education_id, vocab_teacher_id),
            ('Viết từ tiếng Anh của "sách".', 'book', NULL, 'Book là từ tiếng Anh của sách.', 'EASY', 'REWRITE_WORD', topic_education_id, vocab_book_id),
            ('Từ tiếng Anh của "bữa sáng" là gì?', 'breakfast', NULL, 'Breakfast là từ tiếng Anh của bữa sáng.', 'MEDIUM', 'REWRITE_WORD', topic_food_id, vocab_breakfast_id),
            ('Viết từ tiếng Anh của "nấu ăn".', 'cooking', NULL, 'Cooking là từ tiếng Anh của nấu ăn.', 'MEDIUM', 'REWRITE_WORD', topic_food_id, vocab_cooking_id);
        
        -- ================================================================================= --
        -- MATCH_COLUMNS: Nối cột (từ tiếng Anh với nghĩa tiếng Việt)
        -- ================================================================================= --
        -- Lưu ý: MATCH_COLUMNS có nhiều từ nên vocabulary_id có thể NULL hoặc dùng từ đầu tiên
        INSERT INTO vocabulary_exercises (question, answer, options, explanation, level, question_type, topic_id, vocabulary_id)
        VALUES
            (
                '["happy", "sad", "angry", "excited"]',
                '{"happy": "vui vẻ", "sad": "buồn", "angry": "tức giận", "excited": "hào hứng"}',
                '["vui vẻ", "buồn", "tức giận", "hào hứng", "sợ hãi"]',
                'Nối các từ tiếng Anh với nghĩa tiếng Việt tương ứng.',
                'EASY',
                'MATCH_COLUMNS',
                topic_emotions_id,
                vocab_happy_id -- Dùng từ đầu tiên làm reference
            ),
            (
                '["school", "teacher", "student", "book"]',
                '{"school": "trường học", "teacher": "giáo viên", "student": "học sinh", "book": "sách"}',
                '["trường học", "giáo viên", "học sinh", "sách", "bút"]',
                'Nối các từ vựng về giáo dục với nghĩa tiếng Việt.',
                'EASY',
                'MATCH_COLUMNS',
                topic_education_id,
                vocab_school_id -- Dùng từ đầu tiên làm reference
            ),
            (
                '["delicious", "breakfast", "lunch", "dinner"]',
                '{"delicious": "ngon", "breakfast": "bữa sáng", "lunch": "bữa trưa", "dinner": "bữa tối"}',
                '["ngon", "bữa sáng", "bữa trưa", "bữa tối", "đồ ăn"]',
                'Nối các từ vựng về đồ ăn với nghĩa tiếng Việt.',
                'MEDIUM',
                'MATCH_COLUMNS',
                topic_food_id,
                vocab_delicious_id -- Dùng từ đầu tiên làm reference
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
                vocab_student_id
            ),
            (
                'What is the English word for "giáo viên"?',
                'A',
                '["teacher", "student", "school", "book"]',
                'Teacher là từ tiếng Anh của giáo viên.',
                'EASY',
                'MULTIPLE_CHOICE',
                topic_education_id,
                vocab_teacher_id
            ),
            (
                'Choose the correct meaning of "breakfast":',
                'B',
                '["bữa trưa", "bữa sáng", "bữa tối", "đồ ăn"]',
                'Breakfast có nghĩa là bữa sáng trong tiếng Việt.',
                'MEDIUM',
                'MULTIPLE_CHOICE',
                topic_food_id,
                vocab_breakfast_id
            ),
            (
                'What does "cooking" mean in Vietnamese?',
                'C',
                '["ăn", "uống", "nấu ăn", "mua"]',
                'Cooking có nghĩa là nấu ăn trong tiếng Việt.',
                'MEDIUM',
                'MULTIPLE_CHOICE',
                topic_food_id,
                vocab_cooking_id
            );
    END
$$;
