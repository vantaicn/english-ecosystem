-- ================================================================================= --
-- SECTION 1: USER & AUTHENTICATION INDEXES
-- Tối ưu hóa cho việc đăng nhập, tra cứu hồ sơ và quản lý admin.
-- ================================================================================= --

-- Tối ưu hóa tra cứu người dùng cho admin panel (ví dụ: lọc theo vai trò và trạng thái)
CREATE INDEX IF NOT EXISTS idx_users_role_status ON users (role, status);

-- Tối ưu hóa tra cứu lịch sử thanh toán của một người dùng
CREATE INDEX IF NOT EXISTS idx_payment_transactions_user_id ON payment_transactions (user_id);
-- Tối ưu hóa tra cứu khi webhook/IPN gọi về
CREATE INDEX IF NOT EXISTS idx_payment_transactions_gateway_transaction_id ON payment_transactions (gateway_transaction_id);

-- Tối ưu hóa tra cứu sổ cái kim cương của một người dùng (rất quan trọng)
-- Sắp xếp theo created_at DESC để lấy lịch sử mới nhất
CREATE INDEX IF NOT EXISTS idx_diamond_transactions_user_id_created_at ON diamond_transactions (user_id, created_at DESC);


-- ================================================================================= --
-- SECTION 2: CORE CONTENT & TOPICS INDEXES
-- Tối ưu hóa việc lấy nội dung học tập.
-- ================================================================================= --

-- Tối ưu hóa tra cứu TẤT CẢ các bảng tham chiếu đến `topics`
CREATE INDEX IF NOT EXISTS idx_vocabularies_topic_id ON vocabularies (topic_id);
CREATE INDEX IF NOT EXISTS idx_posts_topic_id ON posts (topic_id);
CREATE INDEX IF NOT EXISTS idx_grammar_exercises_topic_id ON grammar_exercises (topic_id);
CREATE INDEX IF NOT EXISTS idx_pronunciation_exercises_topic_id ON pronunciation_exercises (topic_id);
CREATE INDEX IF NOT EXISTS idx_listening_exercises_topic_id ON listening_exercises (topic_id);
CREATE INDEX IF NOT EXISTS idx_vstep_speaking_parts_topic_id ON vstep_speaking_parts (topic_id);
CREATE INDEX IF NOT EXISTS idx_vstep_writing_parts_topic_id ON vstep_writing_parts (topic_id);
CREATE INDEX IF NOT EXISTS idx_flyer_reading_writing_parts_topic_id ON flyer_reading_writing_parts (topic_id);
CREATE INDEX IF NOT EXISTS idx_flyer_questions_topic_id ON flyer_questions (topic_id);

-- Tối ưu hóa tra cứu từ vựng theo cấp độ và nhãn
CREATE INDEX IF NOT EXISTS idx_vocabularies_level_label ON vocabularies (level, label);

-- Tối ưu hóa tra cứu bài tập ngữ pháp theo bài học
CREATE INDEX IF NOT EXISTS idx_grammar_exercises_grammar_id ON grammar_exercises (grammar_id);

-- Tối ưu hóa tra cứu bài tập phát âm theo bài học
CREATE INDEX IF NOT EXISTS idx_pronunciation_exercises_pronunciation_id ON pronunciation_exercises (pronunciation_id);

-- Tối ưu hóa tra cứu các đề thi theo loại (VSTEP/FLYER)
CREATE INDEX IF NOT EXISTS idx_tests_test_label ON tests (test_label);


-- ================================================================================= --
-- SECTION 3: SOCIAL (POSTS & COMMENTS) INDEXES
-- Tối ưu hóa cho việc hiển thị diễn đàn, bài đăng và bình luận.
-- ================================================================================= --

-- Tối ưu hóa cho query lấy feed chính (các bài đã publish, mới nhất lên đầu)
CREATE INDEX IF NOT EXISTS idx_posts_status_created_at_desc ON posts (status, created_at DESC);
-- Tối ưu hóa cho query lấy bài đăng của một tác giả
CREATE INDEX IF NOT EXISTS idx_posts_author_id ON posts (author_id);

-- Tối ưu hóa cho query lấy bình luận của một bài đăng (rất quan trọng)
CREATE INDEX IF NOT EXISTS idx_user_comments_post_id_status ON user_comments (post_id, status);
-- Tối ưu hóa cho query lấy các bình luận trả lời (replies)
CREATE INDEX IF NOT EXISTS idx_user_comments_parent_comment_id ON user_comments (parent_comment_id);
-- Tối ưu hóa cho query lấy bình luận của một tác giả
CREATE INDEX IF NOT EXISTS idx_user_comments_author_id ON user_comments (author_id);

-- Tối ưu hóa query "người dùng này đã thích/không thích những bài đăng nào?"
CREATE INDEX IF NOT EXISTS idx_user_post_interactions_user_id ON user_post_interactions (user_id);
-- Tối ưu hóa query "người dùng này đã thích/không thích những bình luận nào?"
CREATE INDEX IF NOT EXISTS idx_user_comment_interactions_user_id ON user_comment_interactions (user_id);

-- Tối ưu hóa tra cứu bảng xếp hạng (ví dụ: lấy 100 người top tuần)
CREATE INDEX IF NOT EXISTS idx_user_leaderboard_lookup ON user_leaderboard (timeframe, period_start, rank);

-- ================================================================================= --
-- SECTION 4: USER-SPECIFIC DATA (History, Notifications, Notebooks)
-- Đây là nhóm index QUAN TRỌNG NHẤT vì dữ liệu này tăng nhanh và luôn bị
-- truy vấn bởi `user_id` / `learner_id` / `owner_id`.
-- ================================================================================= --

-- Tối ưu hóa query lấy thông báo chưa đọc của người dùng
CREATE INDEX IF NOT EXISTS idx_notifications_user_id_status ON notifications (user_id, status, created_at DESC);

-- Tối ưu hóa query lấy lịch sử hoạt động của người dùng
CREATE INDEX IF NOT EXISTS idx_activity_histories_user_id ON activity_histories (user_id);


-- Tối ưu hóa query lấy lịch sử học từ vựng của người dùng
CREATE INDEX IF NOT EXISTS idx_learn_vocabulary_histories_learner_id ON learn_vocabulary_histories (learner_id);
-- Tối ưu hóa query "từ vựng này đã được bao nhiêu người học?"
CREATE INDEX IF NOT EXISTS idx_learn_vocabulary_histories_vocabulary_id ON learn_vocabulary_histories (vocabulary_id);

-- Tối ưu hóa query lấy lịch sử học ngữ pháp của người dùng
CREATE INDEX IF NOT EXISTS idx_learn_grammar_histories_learner_id ON learn_grammar_histories (learner_id);
CREATE INDEX IF NOT EXISTS idx_learn_grammar_histories_grammar_id ON learn_grammar_histories (grammar_id);

-- Tối ưu hóa query lấy lịch sử học phát âm của người dùng
CREATE INDEX IF NOT EXISTS idx_learn_pronunciation_histories_learner_id ON learn_pronunciation_histories (learner_id);
CREATE INDEX IF NOT EXISTS idx_learn_pronunciation_histories_pronunciation_id ON learn_pronunciation_histories (pronunciation_id);

-- Tối ưu hóa query lấy lịch sử làm bài tập nghe của người dùng
CREATE INDEX IF NOT EXISTS idx_listening_exercise_histories_learner_id ON listening_exercise_histories (learner_id);
CREATE INDEX IF NOT EXISTS idx_listening_exercise_histories_exercise_id ON listening_exercise_histories (listening_exercise_id);

-- Tối ưu hóa query lấy lịch sử làm bài tập ngữ pháp của người dùng
CREATE INDEX IF NOT EXISTS idx_grammar_exercise_histories_learner_id ON grammar_exercise_histories (learner_id);
CREATE INDEX IF NOT EXISTS idx_grammar_exercise_histories_exercise_id ON grammar_exercise_histories (grammar_exercise_id);

-- Tối ưu hóa query lấy lịch sử làm bài tập phát âm của người dùng
CREATE INDEX IF NOT EXISTS idx_pronunciation_exercise_histories_learner_id ON pronunciation_exercise_histories (learner_id);
CREATE INDEX IF NOT EXISTS idx_pronunciation_exercise_histories_exercise_id ON pronunciation_exercise_histories (pronunciation_exercise_id);


-- ================================================================================= --
-- SECTION 5 & 6: VSTEP & FLYER TEST STRUCTURE INDEXES
-- Tối ưu hóa việc tải cấu trúc đề thi (lấy các phần, các câu hỏi).
-- ================================================================================= --

-- Tối ưu hóa lấy các section của một đề thi
CREATE INDEX IF NOT EXISTS idx_vstep_sections_test_id ON vstep_sections (test_id);
CREATE INDEX IF NOT EXISTS idx_flyer_sections_test_id ON flyer_sections (test_id);

-- Tối ưu hóa lấy các 'part' của một 'section'
CREATE INDEX IF NOT EXISTS idx_vstep_speaking_parts_section_id ON vstep_speaking_parts (section_id);
CREATE INDEX IF NOT EXISTS idx_vstep_writing_parts_section_id ON vstep_writing_parts (section_id);
CREATE INDEX IF NOT EXISTS idx_vstep_reading_parts_section_id ON vstep_reading_parts (section_id);
CREATE INDEX IF NOT EXISTS idx_vstep_listening_parts_section_id ON vstep_listening_parts (section_id);

CREATE INDEX IF NOT EXISTS idx_flyer_reading_writing_parts_section_id ON flyer_reading_writing_parts (section_id);
CREATE INDEX IF NOT EXISTS idx_flyer_listening_parts_section_id ON flyer_listening_parts (section_id);
CREATE INDEX IF NOT EXISTS idx_flyer_speaking_parts_section_id ON flyer_speaking_parts (section_id);

-- Tối ưu hóa lấy câu hỏi trắc nghiệm cho một 'part' VSTEP (rất quan trọng)
CREATE INDEX IF NOT EXISTS idx_multiple_choice_questions_part_id_type ON multiple_choice_questions (part_id, type);

-- Tối ưu hóa lấy câu hỏi cho một 'part' Flyer
CREATE INDEX IF NOT EXISTS idx_flyer_questions_part_id ON flyer_questions (part_id);

-- Tối ưu hóa lấy các lựa chọn trả lời cho một câu hỏi Flyer
CREATE INDEX IF NOT EXISTS idx_flyer_part_answers_question_id ON flyer_part_answers (question_id);
-- Tối ưu hóa lấy các lựa chọn trả lời cho một 'part' (nếu question_id là NULL)
CREATE INDEX IF NOT EXISTS idx_flyer_part_answers_part_id ON flyer_part_answers (part_id);


-- SECTION 7: VSTEP & FLYER TEST HISTORIES INDEXES
-- Tối ưu hóa việc tra cứu lịch sử làm bài thi của người dùng.

-- Tối ưu hóa lấy lịch sử làm đề thi đầy đủ của người dùng
CREATE INDEX IF NOT EXISTS idx_full_vstep_test_histories_user_id ON full_vstep_test_histories (user_id);
CREATE INDEX IF NOT EXISTS idx_full_flyer_test_histories_user_id ON full_flyer_test_histories (user_id);

-- Tối ưu hóa lấy lịch sử làm 'section' của người dùng
CREATE INDEX IF NOT EXISTS idx_vstep_section_histories_user_id ON vstep_section_histories (user_id);
CREATE INDEX IF NOT EXISTS idx_flyer_section_histories_user_id ON flyer_section_histories (user_id);

-- Tối ưu hóa lấy các 'section_history' của một 'full_test_history'
CREATE INDEX IF NOT EXISTS idx_vstep_section_histories_full_test_history_id ON vstep_section_histories (full_test_history_id);
CREATE INDEX IF NOT EXISTS idx_flyer_section_histories_full_test_history_id ON flyer_section_histories (full_test_history_id);

-- Tối ưu hóa lấy câu trả lời chi tiết của một lượt làm 'section'
CREATE INDEX IF NOT EXISTS idx_user_vstep_part_answers_part_history_id ON user_vstep_part_answers (part_history_id);
CREATE INDEX IF NOT EXISTS idx_user_flyer_part_answers_part_history_id ON user_flyer_part_answers (part_history_id);

CREATE OR REPLACE FUNCTION update_modified_column()
    RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = now();
    RETURN NEW;
END;
$$ language 'plpgsql';

CREATE TRIGGER update_grammars_modtime BEFORE UPDATE ON grammars FOR EACH ROW EXECUTE PROCEDURE update_modified_column();
CREATE TRIGGER update_pronunciations_modtime BEFORE UPDATE ON pronunciations FOR EACH ROW EXECUTE PROCEDURE update_modified_column();
CREATE TRIGGER update_vocabularies_modtime BEFORE UPDATE ON vocabularies FOR EACH ROW EXECUTE PROCEDURE update_modified_column();
