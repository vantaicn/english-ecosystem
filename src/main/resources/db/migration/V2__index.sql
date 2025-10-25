-- ================================================================================= --
-- SECTION 2: CORE TABLES
-- ================================================================================= --

-- users: Index cho các cột status và role để lọc nhanh
CREATE INDEX IF NOT EXISTS idx_users_status ON users (status);
CREATE INDEX IF NOT EXISTS idx_users_role ON users (role);

-- topics: Index cho cột 'type' để lọc chủ đề theo loại (POST, VOCABULARY, v.v.)
CREATE INDEX IF NOT EXISTS idx_topics_type ON topics (type);

-- grammars: Index cho 'grammar_label' để lọc theo VSTEP/FLYER
CREATE INDEX IF NOT EXISTS idx_grammars_grammar_label ON grammars (grammar_label);

-- pronunciations: Index cho FK (tham chiếu đến chính nó)
CREATE INDEX IF NOT EXISTS idx_pronunciations_confusing_ipa_id ON pronunciations (confusing_ipa_id);

-- tests: Index cho 'test_label' để lọc đề thi
CREATE INDEX IF NOT EXISTS idx_tests_test_label ON tests (test_label);

-- policies: Index cho 'policy_type' để tìm chính sách cụ thể
CREATE INDEX IF NOT EXISTS idx_policies_policy_type ON policies (policy_type);

-- ================================================================================= --
-- SECTION 3: LEARNING CONTENT & USER INTERACTION
-- ================================================================================= --

-- vocabularies: Index cho FK và các cột lọc phổ biến
CREATE INDEX IF NOT EXISTS idx_vocabularies_topic_id ON vocabularies (topic_id);
CREATE INDEX IF NOT EXISTS idx_vocabularies_level ON vocabularies (level);
CREATE INDEX IF NOT EXISTS idx_vocabularies_label ON vocabularies (label);

-- posts: Indexes cực kỳ quan trọng cho forum/blog
CREATE INDEX IF NOT EXISTS idx_posts_topic_id ON posts (topic_id);
CREATE INDEX IF NOT EXISTS idx_posts_author_id ON posts (author_id);
CREATE INDEX IF NOT EXISTS idx_posts_status ON posts (status);
CREATE INDEX IF NOT EXISTS idx_posts_published_topic_created ON posts (topic_id, created_at DESC) WHERE status = 'PUBLISHED';
-- Index tổng hợp để lấy bài đăng theo chủ đề, trạng thái và sắp xếp theo ngày tạo (query rất phổ biến)
CREATE INDEX IF NOT EXISTS idx_posts_topic_status_created ON posts (topic_id, status, created_at DESC);

-- user_comments: Indexes quan trọng để hiển thị cây bình luận
CREATE INDEX IF NOT EXISTS idx_user_comments_author_id ON user_comments (author_id);
CREATE INDEX IF NOT EXISTS idx_user_comments_post_id ON user_comments (post_id);
CREATE INDEX IF NOT EXISTS idx_user_comments_parent_comment_id ON user_comments (parent_comment_id);
-- Index tổng hợp để lấy bình luận cho 1 bài đăng, theo trạng thái và ngày tạo
CREATE INDEX IF NOT EXISTS idx_user_comments_post_status_created ON user_comments (post_id, status, created_at DESC);

-- comment_histories: Index cho FK
CREATE INDEX IF NOT EXISTS idx_comment_histories_comment_id ON comment_histories (comment_id);

-- user_comment_interactions: PK đã (comment_id, user_id). Thêm index đảo ngược để tìm "user đã like những comment nào"
CREATE INDEX IF NOT EXISTS idx_user_comment_interactions_user_id ON user_comment_interactions (user_id);

-- user_post_interactions: Tương tự, thêm index đảo ngược cho user_id
CREATE INDEX IF NOT EXISTS idx_user_post_interactions_user_id ON user_post_interactions (user_id);

-- user_leaderboard: Index quan trọng nhất để TRUY VẤN bảng xếp hạng
-- PK (user_id, timeframe, period_start) dùng để UPSERT, nhưng vô dụng khi truy vấn "top 10"
-- Index này phục vụ query: WHERE timeframe = ? AND period_start = ? ORDER BY score DESC
CREATE INDEX IF NOT EXISTS idx_user_leaderboard_query ON user_leaderboard (timeframe, period_start, score DESC);


-- ================================================================================= --
-- SECTION 4: USER-SPECIFIC DATA (History, Notifications, Notebooks)
-- ================================================================================= --

-- notifications: Index quan trọng để lấy thông báo cho user
CREATE INDEX IF NOT EXISTS idx_notifications_user_id ON notifications (user_id);
CREATE INDEX IF NOT EXISTS idx_notifications_sender_id ON notifications (sender_id);
-- Index tổng hợp cho query "lấy thông báo CHƯA ĐỌC của user_id, mới nhất trước"
CREATE INDEX IF NOT EXISTS idx_notifications_user_status_created ON notifications (user_id, status, created_at DESC);

-- activity_histories: Index để lấy lịch sử của 1 user
CREATE INDEX IF NOT EXISTS idx_activity_histories_user_id ON activity_histories (user_id);
CREATE INDEX IF NOT EXISTS idx_activity_histories_user_created ON activity_histories (user_id, created_at DESC);

-- vocabulary_notebooks: Index cho sổ tay cá nhân
CREATE INDEX IF NOT EXISTS idx_vocabulary_notebooks_owner_id ON vocabulary_notebooks (owner_id);
CREATE INDEX IF NOT EXISTS idx_vocabulary_notebooks_topic_id ON vocabulary_notebooks (topic_id);
-- Index để lọc từ cần ôn tập (status) hoặc theo thời gian (review_at)
CREATE INDEX IF NOT EXISTS idx_vocabulary_notebooks_owner_status ON vocabulary_notebooks (owner_id, status);
CREATE INDEX IF NOT EXISTS idx_vocabulary_notebooks_review_at ON vocabulary_notebooks (review_at);

-- grammar_notebooks: Tương tự sổ tay từ vựng
CREATE INDEX IF NOT EXISTS idx_grammar_notebooks_owner_id ON grammar_notebooks (owner_id);
CREATE INDEX IF NOT EXISTS idx_grammar_notebooks_owner_status ON grammar_notebooks (owner_id, status);
CREATE INDEX IF NOT EXISTS idx_grammar_notebooks_review_at ON grammar_notebooks (review_at);

-- ================================================================================= --
-- SECTION 5: EXERCISES & LEARNING HISTORIES
-- ================================================================================= --

-- grammar_exercises: Index để lấy bài tập theo bài ngữ pháp
CREATE INDEX IF NOT EXISTS idx_grammar_exercises_grammar_id ON grammar_exercises (grammar_id);

-- pronunciation_exercises: Index để lấy bài tập theo bài phát âm
CREATE INDEX IF NOT EXISTS idx_pronunciation_exercises_pron_id ON pronunciation_exercises (pronunciation_id);

-- learn_vocabulary_histories: Index lịch sử học
CREATE INDEX IF NOT EXISTS idx_learn_vocabulary_histories_learner_id ON learn_vocabulary_histories (learner_id);
CREATE INDEX IF NOT EXISTS idx_learn_vocabulary_histories_vocabulary_id ON learn_vocabulary_histories (vocabulary_id);
-- Index tổng hợp để kiểm tra "user này đã học từ này chưa"
CREATE INDEX IF NOT EXISTS idx_learn_vocab_histories_learner_vocab ON learn_vocabulary_histories (learner_id, vocabulary_id);

-- learn_grammar_histories: Tương tự
CREATE INDEX IF NOT EXISTS idx_learn_grammar_histories_learner_id ON learn_grammar_histories (learner_id);
CREATE INDEX IF NOT EXISTS idx_learn_grammar_histories_grammar_id ON learn_grammar_histories (grammar_id);
CREATE INDEX IF NOT EXISTS idx_learn_grammar_histories_learner_grammar ON learn_grammar_histories (learner_id, grammar_id);

-- learn_pronunciation_histories: Tương tự
CREATE INDEX IF NOT EXISTS idx_learn_pronunciation_histories_learner_id ON learn_pronunciation_histories (learner_id);
CREATE INDEX IF NOT EXISTS idx_learn_pronunciation_histories_pron_id ON learn_pronunciation_histories (pronunciation_id);
CREATE INDEX IF NOT EXISTS idx_learn_pron_histories_learner_pron ON learn_pronunciation_histories (learner_id, pronunciation_id);

-- listening_exercise_histories:
CREATE INDEX IF NOT EXISTS idx_listening_exercise_histories_learner_id ON listening_exercise_histories (learner_id);

-- grammar_exercise_histories:
CREATE INDEX IF NOT EXISTS idx_grammar_exercise_histories_learner_id ON grammar_exercise_histories (learner_id);
CREATE INDEX IF NOT EXISTS idx_grammar_exercise_histories_grammar_id ON grammar_exercise_histories (grammar_id);

-- pronunciation_exercise_histories:
CREATE INDEX IF NOT EXISTS idx_pronunciation_exercise_histories_learner_id ON pronunciation_exercise_histories (learner_id);
CREATE INDEX IF NOT EXISTS idx_pronunciation_exercise_histories_pron_id ON pronunciation_exercise_histories (pronunciation_exercise_id);

-- ================================================================================= --
-- SECTION 6: VSTEP TEST STRUCTURE & HISTORIES
-- ================================================================================= --

-- vstep_sections: Index để lấy các section của 1 đề thi
CREATE INDEX IF NOT EXISTS idx_vstep_sections_test_id ON vstep_sections (test_id);

-- vstep_speaking_parts: Index để lấy các part của 1 section
CREATE INDEX IF NOT EXISTS idx_vstep_speaking_parts_section_id ON vstep_speaking_parts (section_id);
CREATE INDEX IF NOT EXISTS idx_vstep_speaking_parts_topic_id ON vstep_speaking_parts (topic_id);

-- vstep_writing_parts:
CREATE INDEX IF NOT EXISTS idx_vstep_writing_parts_section_id ON vstep_writing_parts (section_id);
CREATE INDEX IF NOT EXISTS idx_vstep_writing_parts_topic_id ON vstep_writing_parts (topic_id);

-- vstep_reading_parts:
CREATE INDEX IF NOT EXISTS idx_vstep_reading_parts_section_id ON vstep_reading_parts (section_id);

-- vstep_listening_parts:
CREATE INDEX IF NOT EXISTS idx_vstep_listening_parts_section_id ON vstep_listening_parts (section_id);

-- multiple_choice_questions: Index quan trọng để lấy câu hỏi cho 1 part
CREATE INDEX IF NOT EXISTS idx_mcq_part_id ON multiple_choice_questions (part_id);
-- Index tổng hợp tối ưu cho việc lấy câu hỏi của 1 part và 1 type (L hoặc R)
CREATE INDEX IF NOT EXISTS idx_mcq_part_id_type ON multiple_choice_questions (part_id, type);
CREATE INDEX IF NOT EXISTS idx_mcq_topic_id ON multiple_choice_questions (topic_id);

-- vstep_section_histories: Index để lấy lịch sử làm bài của user
CREATE INDEX IF NOT EXISTS idx_vstep_section_histories_user_id ON vstep_section_histories (user_id);
CREATE INDEX IF NOT EXISTS idx_vstep_section_histories_section_id ON vstep_section_histories (section_id);
-- Index tổng hợp lấy lịch sử của user cho 1 section cụ thể, mới nhất trước
CREATE INDEX IF NOT EXISTS idx_vstep_section_histories_user_section ON vstep_section_histories (user_id, section_id, start_time DESC);

-- user_vstep_part_answers: Index để lấy chi tiết câu trả lời của 1 lượt làm bài
CREATE INDEX IF NOT EXISTS idx_user_vstep_part_answers_part_history_id ON user_vstep_part_answers (part_history_id);

-- full_vstep_test_histories: Index lịch sử làm full test
CREATE INDEX IF NOT EXISTS idx_full_vstep_test_histories_user_id ON full_vstep_test_histories (user_id);
CREATE INDEX IF NOT EXISTS idx_full_vstep_test_histories_test_id ON full_vstep_test_histories (test_id);
CREATE INDEX IF NOT EXISTS idx_full_vstep_test_histories_user_test ON full_vstep_test_histories (user_id, test_id, start_time DESC);

-- ================================================================================= --
-- SECTION 7: FLYER TEST STRUCTURE & HISTORIES (Tương tự VSTEP)
-- ================================================================================= --

-- flyer_sections:
CREATE INDEX IF NOT EXISTS idx_flyer_sections_test_id ON flyer_sections (test_id);

-- flyer_reading_writing_parts:
CREATE INDEX IF NOT EXISTS idx_flyer_rw_parts_section_id ON flyer_reading_writing_parts (section_id);
CREATE INDEX IF NOT EXISTS idx_flyer_rw_parts_topic_id ON flyer_reading_writing_parts (topic_id);

-- flyer_listening_parts:
CREATE INDEX IF NOT EXISTS idx_flyer_listening_parts_section_id ON flyer_listening_parts (section_id);

-- flyer_speaking_parts:
CREATE INDEX IF NOT EXISTS idx_flyer_speaking_parts_section_id ON flyer_speaking_parts (section_id);

-- flyer_questions:
CREATE INDEX IF NOT EXISTS idx_flyer_questions_part_id ON flyer_questions (part_id);
CREATE INDEX IF NOT EXISTS idx_flyer_questions_part_id_type ON flyer_questions (part_id, type);
CREATE INDEX IF NOT EXISTS idx_flyer_questions_topic_id ON flyer_questions (topic_id);

-- flyer_part_answers:
CREATE INDEX IF NOT EXISTS idx_flyer_part_answers_question_id ON flyer_part_answers (question_id);
CREATE INDEX IF NOT EXISTS idx_flyer_part_answers_part_id ON flyer_part_answers (part_id);

-- flyer_section_histories:
CREATE INDEX IF NOT EXISTS idx_flyer_section_histories_user_id ON flyer_section_histories (user_id);
CREATE INDEX IF NOT EXISTS idx_flyer_section_histories_section_id ON flyer_section_histories (section_id);
CREATE INDEX IF NOT EXISTS idx_flyer_section_histories_user_part ON flyer_section_histories (user_id, section_id, start_time DESC);

-- user_flyer_part_answers:
CREATE INDEX IF NOT EXISTS idx_user_flyer_part_answers_part_history_id ON user_flyer_part_answers (part_history_id);

-- full_flyer_test_histories:
CREATE INDEX IF NOT EXISTS idx_full_flyer_test_histories_user_id ON full_flyer_test_histories (user_id);
CREATE INDEX IF NOT EXISTS idx_full_flyer_test_histories_test_id ON full_flyer_test_histories (test_id);
CREATE INDEX IF NOT EXISTS idx_full_flyer_test_histories_user_test ON full_flyer_test_histories (user_id, test_id, start_time DESC);